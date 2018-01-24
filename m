From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Complete build on "wide" public cloud?
Date: Wed, 24 Jan 2018 12:51:10 +0000
Message-ID: <30525.c360120978@nixpkgs.nixlore.dev>
In-Reply-To: <30525@nixpkgs.nixlore.dev>
References: <30525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30525#issuecomment-360120978
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a second iteration of this idea. This is based on a braindump over at lukego/live#22.

Goal: Build a set of benchmarks in parallel using cloud resources. The benchmarks are plain Nix derivations but they are expected to be numerous (thousands), to be independent (no build dependencies from one benchmark to another), and to have similar dependencies.

Solution:

1. Build a NixOS image with a nix store containing all dependencies for all benchmarks (union).
2. Create a Google Pub/Sub message queue with one event per benchmark that needs to run.
3. Execute builds for the events automatically using a Google Managed Instance Group with a suitable instance type (["Scaling Based on a Queue-Based Workload"](https://cloud.google.com/compute/docs/autoscaler/scaling-queue-based)).

This way the software dependencies are built locally, the GCE instances boot with a pre-populated Nix store, and the Google infrastructure is responsible for starting and stopping VM instances based on e.g. goal of a 2:1 ratio of pending builds to VMs. The results of the benchmark derivations would need to be scavenged back into our own Nix store e.g. via a Pub/Sub stream of results.

This would hopefully execute the full benchmark campaign in O(log n) time and it may be possible to improve this to O(1) depending on the auto-scaling policy. This could be attractive with a basic price of $0.02 per hour for 2-vCPU instances (suitable for single-core benchmarks) and per-second billing increments.

Risks:
- Can GCE be depended on to supply ~1000 small VM instances at short notice?

I also considered the new Hetzner Cloud. This is about half the cost of GCE but does not seem suitable due to coarse per-hour billing increments. The whole idea here is to reduce hours/days/weeks of CPU-time down to minutes of wall-clock time and the billing model would need to support this.

Whaddayareckon?

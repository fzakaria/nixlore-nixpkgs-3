From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdkafka: 1.2.0 -> 1.2.2
Date: Wed, 06 Nov 2019 18:41:23 +0000
Message-ID: <72562.r312656905@nixpkgs.nixlore.dev>
In-Reply-To: <72562@nixpkgs.nixlore.dev>
References: <72562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72562#pullrequestreview-312656905
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream changelog:

> 
> Warning: v1.2.1 has a producer performance regression which may affect high-throughput producer applications. We recommend such users to stay on v1.2.0.
> 
> v1.2.1 is a maintenance release:
> 
> * Properly handle new Kafka-framed SASL GSSAPI frame semantics on Windows (#2542).
> This bug was introduced in v1.2.0 and broke GSSAPI authentication on Windows.
> * Fix msgq (re)insertion code to avoid O(N^2) insert sort operations on retry (#2508)
> The msgq insert code now properly handles interleaved and overlapping
> message range inserts, which may occur during Producer retries for
> high-throughput applications.
> * configure: added --disable-c11threads to avoid using libc-provided C11 threads.
> * configure: added more autoconf compatibility options to ignore

We should probably wait for the next patch release.

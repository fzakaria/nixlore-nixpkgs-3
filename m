From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Tue, 02 Feb 2021 18:37:30 +0000
Message-ID: <10726.c771875844@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-771875844
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at KUP again and while the source code still doesn't seem to be available, I did find the [paper](https://sanidhya.github.io/pubs/2016/kup.pdf) and [talk audio/slides](https://www.usenix.org/conference/atc16/technical-sessions/presentation/kashyap). Also there's a [Red Hat post](https://www.redhat.com/en/blog/using-criu-upgrade-vpn-servers-kernel-without-dropping-connections) which shows how to preserve one application (but not the whole system like KUP does).

The reason I'm so KUP-focused is that KUP can do updates between arbitrary versions (e.g. major updates), while the other solutions are hacky and only support minor patches. Since NixOS is based on configuration switching there's little control over the size of the kernel delta.

For this issue to move forward with KUP I see two main actions:
1. bug @sanidhya until he releases the KUP code / tells us where to find it (email on https://sanidhya.github.io/)
2. play around based on the Red Hat example with vanilla CRIU to get something like KUP but without the memory dump/load optimization

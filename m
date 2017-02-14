From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 00:31:45 +0000
Message-ID: <16654.c279569188@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-279569188
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resurrected the `setuid` behavior: we produce a single wrapper program and copy it into the wrapper dir then emit a `{program}.real` file containing the path to the source program. I pulled the real file reading logic directly from the old setuid-wrapper.c program.

I tested this on my EC2 test machine by deploying the system with the updated branch and verified that it builds successfully but also that `ping` uses the capabilities given to it and that some of the other setuid-wrapped programs work as expected.

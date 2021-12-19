From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container private networking not working when hardened profile is enabled
Date: Sun, 19 Dec 2021 13:12:35 +0000
Message-ID: <38676.c997389886@nixpkgs.nixlore.dev>
In-Reply-To: <38676@nixpkgs.nixlore.dev>
References: <38676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38676#issuecomment-997389886
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello ! I stumbled upon this issue while trying to add a container with a private network, so I'm not sure this issue is resolved: I still had to add `boot.kernelModules = [ "veth" ];` as @yvt suggested, which fixed the container startup.

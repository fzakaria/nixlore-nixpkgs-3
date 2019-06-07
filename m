From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix electron crash when using file chooser dialog
Date: Fri, 07 Jun 2019 17:00:06 +0000
Message-ID: <55057.c499961597@nixpkgs.nixlore.dev>
In-Reply-To: <55057@nixpkgs.nixlore.dev>
References: <55057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55057#issuecomment-499961597
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar wrote:
> How does this relate to electron apps? Is `lib/electron` used by them as an interpreter (e.g. in shebang)?

Some packages like [riot-desktop](https://github.com/NixOS/nixpkgs/blob/06195c925f1268f06591bea5e54d441bf941ce31/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix#L52), which is affected by the issue solved by this PR, launch the `electron` binary to wrap web apps.

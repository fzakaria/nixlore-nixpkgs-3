From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot service: don't remove directories from EFI dir
Date: Fri, 07 Jun 2019 14:47:34 +0000
Message-ID: <62065.c499914100@nixpkgs.nixlore.dev>
In-Reply-To: <62065@nixpkgs.nixlore.dev>
References: <62065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62065#issuecomment-499914100
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should treat this conservatively. Directories were created definitely not by us and for some reason. For example if someone runs fwupdmgr and then nixos-rebuild the firmware capsule will be removed which is not what we want.

On June 7, 2019 5:45:15 PM GMT+03:00, Jan Tojnar <notifications@github.com> wrote:
>Should not we delete the directories as outlined
>[here](https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-385427627)
>instead?
>
>--
>You are receiving this because you modified the open/close state.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/62065#issuecomment-499913167

--
Nikolay.

From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: init at 0.5.2.1
Date: Tue, 21 May 2019 19:13:28 +0000
Message-ID: <61742.c494520774@nixpkgs.nixlore.dev>
In-Reply-To: <61742@nixpkgs.nixlore.dev>
References: <61742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-494520774
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this to work you need another PR merged in your tree - look in this PR description (it's difficult to quickly find from phone, sorry).

On May 21, 2019 10:11:27 PM GMT+03:00, "Rémi NICOLE" <notifications@github.com> wrote:
>I've tested for a bit, but couldn't manage to run Steam from Lutris
>(Note: I don't have steam in my systemPackages/user packages):
>
>```
>2019-05-21 21:00:49,199: Runtime disabled by system configuration
>Running /nix/store/6vpgynlgifmrxzr1pw1acfr08da154ic-steam/bin/steam
>
>** (process:7692): WARNING **: 21:00:49.563: chrootenv doesn't stack!
>** Message: 21:00:49.564: Requires Linux version >= 3.19 built with
>CONFIG_USER_NS
>
>** (process:7694): ERROR **: 21:00:49.565: main: unshare: Operation not
>permitted
>Waiting on children
>Exit with returncode -5
>```
>
>Unfortunately I have no idea where the "unshare" comes from :-/
>
>Kernel is 4.19.44 and CONFIG_USER_NS is enabled
>
>Here's what I did to test this Lutris:
>
>```sh
># From local nixpkgs
>git fetch upstream pull/61742/head:
>git checkout FETCH_HEAD
>nix build -f . lutris
>./result/bin/lutris
>```
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-494520099

--
Nikolay.

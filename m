From: "afldcr" <afldcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.2.3 -> 1.3.2
Date: Sat, 16 Dec 2017 22:48:38 +0000
Message-ID: <32742.c352217353@nixpkgs.nixlore.dev>
In-Reply-To: <32742@nixpkgs.nixlore.dev>
References: <32742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32742#issuecomment-352217353
X-GitHub-Login: afldcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch. I missed it when I was patching the new file. Will update soon
and check the file more thoroughly.

On December 16, 2017 at 13:04:44, Orivej Desh (notifications@github.com)
wrote:

> *@orivej* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/version-management/gitea/static-root-path.patch
> <https://github.com/NixOS/nixpkgs/pull/32742#discussion_r157351115>:
>
> >  + StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString("@data@")
> -       AppDataPath = sec.Key("APP_DATA_PATH").MustString("data")
> +       AppDataPath = sec.Key("APP_DATA_PATH").MustString(path.Join(AppWorkPath, "data"))
>
> Should not this instance of AppWorkPath be replaced by @data@ too?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/32742#pullrequestreview-83984112>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAUdp5G6Tdtn0zDL5dcltk-Zqse9Yd2Yks5tBDBsgaJpZM4REZ02>
> .
>

From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to configure ZFS event daemon
Date: Tue, 22 Jan 2019 07:59:29 +0000
Message-ID: <54435.c456304208@nixpkgs.nixlore.dev>
In-Reply-To: <54435@nixpkgs.nixlore.dev>
References: <54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54435#issuecomment-456304208
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I bet this is because one option is defined as ”.text” and the other as
“.source”. I’m on a phone and can’t test it out, but try something like:

environment.etc."zfs/zed.d/zed.rc" = lib.mkOverride 99 { text = “...”; };

Or something like that?

On Mon, Jan 21, 2019 at 11:56 PM Jos van Bakel <notifications@github.com>
wrote:

> Thanks for your quick response :)
>
> Unfortunately the error remains the same:
>
> environment.etc."zfs/zed.d/zed.rc".text = lib.mkOverride 99 "...";
>
> ...
> duplicate entry zfs/zed.d/zed.rc -> /nix/store/9mkizvi55k5dj5k0iikljgbfgqkd8fnw-etc-zed.rc
> mismatched duplicate entry  <-> /nix/store/9mkizvi55k5dj5k0iikljgbfgqkd8fnw-etc-zed.rc
> ...
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/54435#issuecomment-456303471>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABB3hS5BT17whGKyStQqlywU5aViRmoSks5vFsQggaJpZM4aLZKF>
> .
>

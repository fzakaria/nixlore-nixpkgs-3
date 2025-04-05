From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Sat, 05 Apr 2025 20:49:56 +0000
Message-ID: <67576.c2781089660@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2781089660
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lastly, I get this strange log when closing the application:
>
> ```
> Failed writing to '/home/sigmanificient/.config/GIMP/3.0/shortcutsrc': Error opening file “/home/sigmanificient/.config/GIMP/3.0/shortcutsrc”: Permission denied
> ```
>
> but the file exists, and contain the following:
>
> ```
> 
> (action "file-print-gtk" "<Primary>p")
> ```
Make sure the file is writeable. I had the same issue, but doing `chmod u+w` on it fixed it (it also is created with the correct permissions after being deleted; maybe it was a bug in an earlier release?).

EDIT: it appears that it generates that file with permissions 444 when generating the default config. Probably an upstream bug.

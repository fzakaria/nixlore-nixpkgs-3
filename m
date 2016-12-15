From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: single binary build
Date: Thu, 15 Dec 2016 10:12:35 +0000
Message-ID: <16406.c267290599@nixpkgs.nixlore.dev>
In-Reply-To: <16406@nixpkgs.nixlore.dev>
References: <16406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-267290599
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric I think all that needs to be done is change the list of process
names `progress` looks at to include the name of the base binary.

On Thu, Dec 15, 2016 at 11:06 AM viric <notifications@github.com> wrote:

> @wmertens <https://github.com/wmertens> "progress" is the tool that
> reports the progress of cp, mv, etc. It greps /proc for those command
> names, and it fails to find the cp/mv/... processes since this change. Now
> I have to grep the PID myself and pass it to "progress".
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-267289349>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlj9dl2T842XAkWBokXxogcsfmiD9ks5rIRE6gaJpZM4I7InT>
> .
>

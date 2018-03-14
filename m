From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 03:35:15 +0000
Message-ID: <36881.c372894100@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372894100
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, why not just add libcardiacarrest to LD_LIBRARY_PATH? Original libpulse will still be in the store, but apps that support ALSA as a fallback will use it directly.
> What I mean is, your diff adds libpulse to environment.sessionVariables.LD_LIBRARY_PATH. Why not just do it vice versa and add libcardiacarrest there, if you don't want to use libpulse?

You can do that too (and in the README linked above I recommend doing exactly that for `firefox` if you can, for security reasons), but then you won't get any of the other benefits from the OP and discussed in the rest of this thread.

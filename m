From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Sun, 20 Oct 2013 13:36:05 +0000
Message-ID: <1090.c26673105@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26673105
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: Thanks for explaining. OK, I agree with you about wrapping in nixos module because of the paths.

But there are some impurities in the plugins, see `grep "/usr/sbin" /nix/store/*munin-available-plugins/.*-wrapped`. How about we just strip out all /usr/{bin,sbin}, and /usr/local{bin,sbin} and rely on the wrapper PATH?

And just for reference, I mentioned on IRC some unfortunate side effects of wrapping munin plugins:
-  the if_ plugins use the last part of the plugin name as interface name. So all interface graphs just are named "-wrapped" and none of them show any data because there are no interfaces named "-wrapped" :/
- if_err_ plugins uses full path /nix/store/2mvgniv9wjy1bpy0iv6l5s4p6zcyfsi2-munin-available-plugins/.if_err_-wrapped .... as graph title. Quite unreadable :/

A bit annoying, but not a show-stopper for a merge.

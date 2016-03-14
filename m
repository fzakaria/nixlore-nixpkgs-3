From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_c?= =?utf-8?q?orresponding_monitor_s=E2=80=A6?=
Date: Mon, 14 Mar 2016 14:55:43 +0000
Message-ID: <13916.c196349994@nixpkgs.nixlore.dev>
In-Reply-To: <13916@nixpkgs.nixlore.dev>
References: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-196349994
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. Could you write out the full paths to the new functions you
suggested. I'll have it changed to your style soon.
On 15/03/2016 1:35 AM, "aszlig" notifications@github.com wrote:

> I'd make it of type listOf (either str (submodule { options.connector =
> ...; options.primary ...; options.extraConfig ...; })), so you still can
> just write
> 
> { xrandrHeads = [ "HDMI-0" "DVI-0" ]; }
> 
> as before but can also mix it with something like
> 
> { xrandrHeads = [
>     "HDMI-0"
>     { display = "DVI-0";
>       primary = true;
>       extraConfig = "stuff that goes into the monitor section";
>     }
>   ];
> }
> 
> and if there is no primary option given the first connector in the list is
> assigned to be the primary head.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-196337423.

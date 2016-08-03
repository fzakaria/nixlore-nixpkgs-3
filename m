From: "Myrl" <Myrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gma500_gfx
Date: Wed, 03 Aug 2016 23:34:24 +0000
Message-ID: <14727.c237407593@nixpkgs.nixlore.dev>
In-Reply-To: <14727@nixpkgs.nixlore.dev>
References: <14727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14727#issuecomment-237407593
X-GitHub-Login: Myrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. I thought I was able to post the solution here. It doesn't support all
PowerVRs OOTB, you need to recompile it.

On Aug 4, 2016 2:30 AM, "Michal Rus" notifications@github.com wrote:

> Same story here, on NixOS Stable, too.
>
> gma500_gfx is not loaded on startup. Instead, i915 is. Blacklisting i915
> and adding gma500_gfx to kernelModules does not help. i915 is still
> loaded, as is gma500_gfx, but it is not visible in lspci -vv, see:
>
> lspci -vv on NixOS 16.03:
>
> 00:02.0 VGA compatible controller: Intel Corporation Atom Processor D2xxx/N2xxx Integrated Graphics Controller (rev 09) (prog-if 00 [VGA controller])
>         Subsystem: ASUSTeK Computer Inc. Device 100b
>         Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx-
>         Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
>         Latency: 0
>         Interrupt: pin A routed to IRQ 11
>         Region 0: Memory at dfc00000 (32-bit, non-prefetchable) [size=1M]
>         Region 1: I/O ports at f100 [size=8]
>         Expansion ROM at <unassigned> [disabled]
>         Capabilities: [d0] Power Management version 2
>                 Flags: PMEClk- DSI+ D1- D2- AuxCurrent=0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)
>                 Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME-
>         Capabilities: [b0] Vendor Specific Information: Len=07 <?>
>         Capabilities: [90] MSI: Enable- Count=1/1 Maskable- 64bit-
>                 Address: 00000000  Data: 0000
>
> The same command on Debian:
>
> 00:02.0 VGA compatible controller: Intel Corporation Atom Processor D2xxx/N2xxx Integrated Graphics Controller (rev 09) (prog-if 00 [VGA controller])
>         Subsystem: ASUSTeK Computer Inc. Atom Processor D2xxx/N2xxx Integrated Graphics Controller
>         Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx+
>         Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
>         Latency: 0
>         Interrupt: pin A routed to IRQ 31
>         Region 0: Memory at dfc00000 (32-bit, non-prefetchable) [size=1M]
>         Region 1: I/O ports at f100 [size=8]
>         [virtual] Expansion ROM at 000c0000 [disabled] [size=128K]
>         Capabilities: [d0] Power Management version 2
>                 Flags: PMEClk- DSI+ D1- D2- AuxCurrent=0mA PME(D0-,D1-,D2-,D3hot-,D3cold-)
>                 Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME-
>         Capabilities: [b0] Vendor Specific Information: Len=07 <?>
>         Capabilities: [90] MSI: Enable+ Count=1/1 Maskable- 64bit-
>                 Address: fee0f00c  Data: 41a2
>         Kernel driver in use: gma500
>         Kernel modules: gma500_gfx
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/14727#issuecomment-237325725,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AJMI5wNjE9tnngSB6DNxyR36jdnGSzKSks5qcN1mgaJpZM4IId1r
> .

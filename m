From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Sun, 13 Dec 2026 05:29:34 +0000
Message-ID: <598757.c7666737890@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7666737890
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213052934.vI4tI_nEk1QtCtlPt-IX96SbCCScf9MqbhYIDo1wOUI@z>

G'day,

Things are looking good!

Full default build of 10a6c1a45181 worked, 82 of 82 packages.

Test suite passed on MI50 (gfx906).  rocblas's has 48 failures also happen
on 7.2.4 and 10.1, so 10.0 related.

Radeon Pro W7500 (gfx1102) also passed for hiprand, rocrand and hipcub. But
still building on rocblas, rocsolver, sparse

... I have machine with x8 MI300s, but it is running ubuntu :( I might try
to see if people would let me switch it to NixOS.

More to follow

Thanks!
Dave

On Fri, Dec 11, 2026 at 6:39 AM anund ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> <https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4889185933>
> ------------------------------
>
> In pkgs/development/rocm-modules/10/rccl/default.nix
> <https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4889185933>:
>
> > @@ -9,7 +9,6 @@
> >    rocm-core,
> >    pkg-config,
> >    clr,
>
> Follow up from #600067 <https://github.com/NixOS/nixpkgs/pull/600067>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4889185933> or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/APMCHTRBSMT56QENREJRUP355QBJNBFGORXXA2LDOOKIFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3DGMBQGU2TGNJTHGSHI6LQMWZXA5LMNRPXEZLROVSXG5C7OJSXM2LFO6BKK5TBNR2WLKRVGY4TCOJYGUZTQMFEOR4XAZNMOB2WY3C7OJSXC5LFON2IFJLWMFWHKZNKGY4DINRWGMZTANRUUR2HS4DFUVUXG43VMWVGC5DUOJUWE5LUMVZZJAVFOZQWY5LFUR2HE5LFURXGC3LFXN2GQ4TFMFSF64DBOJ2GSY3JOBQW45C7MFRXI2LWNF2HTAVFOZQWY5LFVRYHK3DML5ZGK4LVMVZXJJDOMFWWLK3UNBZGKYLEL52HS4DFQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNHGEYDQNZVGQ2KI3TBNVS2QYLDORXXEX3JMSTXI4TJM5TWK4VVOB2WY3C7OJSXC5LFON2F64TFOZUWK53FMSWHG5LCNJSWG5C7OR4XAZNRKB2WY3CSMVYXKZLTORJGK5TJMV3Q>
> .
> You are receiving this email because you commented on the thread.
>
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>
> .
>
>

--
Regards,
Dave Seddon
+1 415 857 5102

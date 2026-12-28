From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init; nixos/river-classic: river -> river-classic
Date: Mon, 28 Dec 2026 21:26:15 +0000
Message-ID: <602184.c8164811688@nixpkgs.nixlore.dev>
In-Reply-To: <602184@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184#issuecomment-8164811688
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the following, rhine shows up as valid desktop session (which is
something I've struggled to get set up for some time) and it launches my
existing rhine config.

That’s good to hear. I’m glad to hear it works with rhine as well

> One thing that would be kind of nice (probably for a future release), is
the ability to add extra commands to the end of the river init script

Yeah I thought about adding something like that but ime modules are much
more difficult to review than packages so I wanted something simple to
start.

If you do use this module going forward, you can just create a wrapper
script around rhine with you startup commands and use that instead. (That’s
probably how we would implement the extra sessions commands lol).

On Mon, Dec 28, 2026 at 12:51 PM Andrew Benbow ***@***.***>
wrote:

> *OulipianSummer* left a comment (NixOS/nixpkgs#602184)
> <https://github.com/NixOS/nixpkgs/pull/602184#issuecomment-8163916522>
>
> @evanwporter <https://github.com/evanwporter> Just checked out this PR
> and it worked just fine for me to launch rhine. I disabled my old init
> script so that this module could step in and do whatever it wants.
>
> Using the following, rhine shows up as valid desktop session (which is
> something I've struggled to get set up for some time) and it launches my
> existing rhine config.
>
> programs.river = {
>   enable = true;
>   windowManager = pkgs.rhine;};
>
> One thing that would be kind of nice (probably for a future release), is
> the ability to add extra commands to the end of the river init script, that
> way I can launch things like a shell or a bar all from the same location. I
> currently use my existing ~/.config/river/init script so I can launch
> DMS, for example.
>
> It's not strictly required as I can use my existing river.rh to do the
> same, but it could be useful to someone.
>
> From my current config.rh
>
> startup [
>     dbus-update-activation-environment --all --systemd
>     dms run
>     channel
>     swayidle -w timeout 300 'dms ipc lock lock' before-sleep 'dms ipc lock lock'
> ]
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/602184?email_source=notifications_author_comment_mention&email_token=A3QHV6LFCF6PVI4NWYAIVXL6ALBVJBFGORXXA2LDOOJYFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3DSOJSGY2TCNJXGKSHI6LQMWSWS43TOVSYFJLWMFWHKZNKGU4DCNBXGI3DMNJYUR2HS4DFVRYHK3DML5ZGK4LVMVZXJKTBOR2HE2LCOV2GK443QKSXMYLMOVS2I5DSOVS2I3TBNVS3W5DIOJSWCZC7OBQXE5DJMNUXAYLOORPWCY3UNF3GS5DZQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNMOB2WY3C7OJSXC5LFON2KI3TBNVS2W5DIOJSWCZC7OR4XAZMCUV3GC3DVMWUDINZZGU2TSOBQURXGC3LFVBQWG5DPOJPWSZECUV3GC3DVMWUDMMBSGY2TEMJSURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2SMRZGAYTEMRWGU22I3TBNVS2S2DBONPWYYLCMVWIFJLWMFWHKZNJGI4TAMJSGI3DSOFENZQW2ZNJNBQXGX3MMFRGK3ECUV3GC3DVMWUTEOJQGEZDEOBYGSSG4YLNMWUWQYLTL5WGCYTFNSBKK5TBNR2WLKJSHEZDGMRSHAZTPJDOMFWWLKLIMFZV63DBMJSWZAVFOZQWY5LFVE3TGMJXGMZTSMRTURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2SNZTG43DIMRSGYZKI3TBNVS2S2DBONPWYYLCMVWKY43VMJVGKY3UL52HS4DFVREXG43VMVBW63LNMVXHJJ3UOJUWOZ3FOKTGG4TFMF2GK&notification_id=%2FNixOS%2Fnixpkgs%2Fpull%2F602184%23issuecomment-8163916522#issuecomment-8163916522>
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6LFZM2V45C5OPNI3I36ALBVJBFGORXXA2LDOOJYFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3DSOJSGY2TCNJXGKSHI6LQMWSWS43TOVSYFJLWMFWHKZNKGU4DCNBXGI3DMNJYUR2HS4DFVRYHK3DML5ZGK4LVMVZXJKTBOR2HE2LCOV2GK443QKSXMYLMOVS2I5DSOVS2I3TBNVS3W5DIOJSWCZC7OBQXE5DJMNUXAYLOORPWCY3UNF3GS5DZQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNMOB2WY3C7OJSXC5LFON2KI3TBNVS2W5DIOJSWCZC7OR4XAZMCUV3GC3DVMWUDINZZGU2TSOBQURXGC3LFVBQWG5DPOJPWSZECUV3GC3DVMWUDMMBSGY2TEMJSURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2SMRZGAYTEMRWGU22I3TBNVS2S2DBONPWYYLCMVWIFJLWMFWHKZNJGI4TAMJSGI3DSOFENZQW2ZNJNBQXGX3MMFRGK3ECUV3GC3DVMWUTEOJQGEZDEOBYGSSG4YLNMWUWQYLTL5WGCYTFNSBKK5TBNR2WLKJSHEZDGMRSHAZTPJDOMFWWLKLIMFZV63DBMJSWZAVFOZQWY5LFVE3TGMJXGMZTSMRTURXGC3LFVFUGC427NRQWEZLMQKSXMYLMOVS2SNZTG43DIMRSGYZKI3TBNVS2S2DBONPWYYLCMVWKO5DSNFTWOZLSUZRXEZLBORS2Y43VMJVGKY3UL52HS4DFVREXG43VMVBW63LNMVXHI>
> .
> You are receiving this email because you were mentioned.
>
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>
> .
>
>

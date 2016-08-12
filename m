From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Fri, 12 Aug 2016 16:59:44 +0000
Message-ID: <10950.c239501421@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-239501421
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To install overridden Steam you need to either use
nixpkgs.config.packageOverrides or use it directly in
environment.systemPackages:

environment.systemPackages = [(pkgs.steam.override { newStdcpp = true; })];

On August 12, 2016 5:06:02 PM GMT+03:00, Alexei Robyn
notifications@github.com wrote:
```
@abbradar <https://github.com/abbradar> @pstn
<https://github.com/pstn> I'm seeing the same error when using the
radeon driver, that is:

|libGL error: unable to load driver: radeonsi_dri.so libGL error:
driver pointer missing libGL error: failed to load driver: radeonsi
libGL error: unable to load driver: swrast_dri.so libGL error:
failed to load driver: swrast |

Setting |nixpkgs.config.steam = pkgs.steam.override { newStdcpp =
true; };| does not help.

—
You are receiving this because you were mentioned.
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-239455244>,
or mute the thread
<https://github.com/notifications/unsubscribe-auth/ABHtGuuodpaBCFfX-SuE1_wJCEE3TGFFks5qfH3KgaJpZM4Gf2C0>.
```

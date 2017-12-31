From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel graphics performance degraded after upgrade to kernel 4.14
Date: Sun, 31 Dec 2017 18:23:56 +0000
Message-ID: <31999.c354617884@nixpkgs.nixlore.dev>
In-Reply-To: <31999@nixpkgs.nixlore.dev>
References: <31999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31999#issuecomment-354617884
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
dc911f5bd8aacfcf8aabd5c26c88e04c837a938e is the first bad commit
commit dc911f5bd8aacfcf8aabd5c26c88e04c837a938e
Author: Jim Bride <jim.bride@linux.intel.com>
Date:   Wed Aug 9 12:48:53 2017 -0700
    drm/i915/edp: Allow alternate fixed mode for eDP if available.
    Some fixed resolution panels actually support more than one mode,
    with the only thing different being the refresh rate.  Having this
    alternate mode available to us is desirable, because it allows us to
    test PSR on panels whose setup time at the preferred mode is too long.
    With this patch we allow the use of the alternate mode if it's
    available and it was specifically requested.
    v2 and v3: Rebase
    v4: * Fix up some leaky mode stuff (Chris)
        * Rebase
    v5: * Fix a NULL pointer derefrence (David Weinehall)
    v6: * Whitespace / spelling / checkpatch clean-up; no functional
          change. (David)
        * Rebase
    Cc: David Weinehall <david.weinehall@linux.intel.com>
    Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
    Cc: Paulo Zanoni <paulo.r.zanoni@intel.com>
    Cc: Jani Nikula <jani.nikula@intel.com>
    Cc: Chris Wilson <chris@chris-wilson.co.uk>
    Reviewed-by: David Weinehall <david.weinehall@linux.intel.com>
    Signed-off-by: Jim Bride <jim.bride@linux.intel.com>
    Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
    Link: https://patchwork.freedesktop.org/patch/msgid/1502308133-26892-1-git-send-email-jim.bride@linux.intel.com
:040000 040000 359878e8318228ad9525ca05cc03c74783c91c1b a6199aae57157bf243cbc288ae4cbbc9aa473de5 M      drivers
```
So I guess it makes sense that that would affect things for some people... My panel has 60Hz and 40Hz rates at 1920x1080. If I go into a mode that only has 60Hz available, then performance goes back to normal.

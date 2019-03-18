From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: do not re-prompt for password
Date: Mon, 18 Mar 2019 06:26:01 +0000
Message-ID: <49896.c473785371@nixpkgs.nixlore.dev>
In-Reply-To: <49896@nixpkgs.nixlore.dev>
References: <49896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49896#issuecomment-473785371
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any difference in behaviour between switch and test, and if so, why would there be?

No difference

> Do I misunderstand that this would break the assumption of mounting un-mounted devices during switch and test?

With ```disable_interactive```, we are dependent on the login manager passing down the password to ```pam_mount```. So if you add an encrypted device which wasn't there at the time of session start and do ```nixos-rebuild```, it would not be available.

The problem without the option is the repeated prompts which happen *all* the time.

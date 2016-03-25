From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crashplan: 3.6.4 -> 4.6.0
Date: Fri, 25 Mar 2016 19:46:00 +0000
Message-ID: <14066.c201454428@nixpkgs.nixlore.dev>
In-Reply-To: <14066@nixpkgs.nixlore.dev>
References: <14066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14066#issuecomment-201454428
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow the hash of the source tar-ball has changed.

```
output path ‘/nix/store/kljk3yhfaax0b8acvqb8c97bvy900lrh-CrashPlan_4.6.0_Linux.tgz’ has sha256 hash ‘13rmmdj048r8k4v7ig4i6pnvwyzc1vasfgksf070bx6ksklgbq47’ when ‘0h9zk6i1pdvl101c8l4v4x6i7q4wkmkqp2dkm0lq7ha96lrvac47’ was expected
```

@jerith666 Do you have any insight why that might be?

Edit: If I use the new tar-ball and try to run `CrashPlanDesktop` I get. 

```
/nix/store/r1ln2ssb9xgs9hahzzcc5spgj65jwnkz-crashplan-4.6.0/bin/.CrashPlanDesktop-wrapped: line 9: /var/lib/crashplan/bin/run.conf: No such file or directory
/nix/store/r1ln2ssb9xgs9hahzzcc5spgj65jwnkz-crashplan-4.6.0/bin/.CrashPlanDesktop-wrapped: line 11: cd: /var/lib/crashplan: No such file or directory
Error: Could not find or load main class com.backup42.desktop.CPDesktop
```

(Maybe I should have opened a new ticked by now…)

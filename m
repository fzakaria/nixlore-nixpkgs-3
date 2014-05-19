From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su inside tmux window: pam_authenticate: Error in service module
Date: Mon, 19 May 2014 07:47:04 +0000
Message-ID: <2686.c43474079@nixpkgs.nixlore.dev>
In-Reply-To: <2686@nixpkgs.nixlore.dev>
References: <2686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2686#issuecomment-43474079
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok `sudo` works with the default nixos pam configuration. **The `su` command does not work due to pam_wheel.so** . Now, I don't know what's wrong because in the journal only says pam_authentication service has failed, without a reason:

```
May 19 09:55:34 somehost su[452]: FAILED su for root by someuser
May 19 09:55:34 somehost su[452]: pam_authenticate: Error in service module
```

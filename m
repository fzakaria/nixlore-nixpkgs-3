From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New NixOS services not starting until a second switch in EC2 image
Date: Wed, 07 Nov 2018 15:00:58 +0000
Message-ID: <23121.c436652026@nixpkgs.nixlore.dev>
In-Reply-To: <23121@nixpkgs.nixlore.dev>
References: <23121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23121#issuecomment-436652026
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future visitors: if you encounter this error the issue might be elsewhere.

Run `systemctl status` and make sure that the state is "running". If you see a "starting" state with a number of jobs in the queue then it means that the system hasn't properly started yet. This can happen when a normal service is set to "oneshot" type for example. Run `systemctl list-jobs` to find out which jobs are holding the boot back.

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Mon, 05 Mar 2018 14:52:58 +0000
Message-ID: <30348.c370443803@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-370443803
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devurandom I had a suspicion ([see here](https://github.com/systemd/systemd/pull/7102#issuecomment-338481611)) that https://github.com/systemd/systemd/pull/7102 might the symptom but not the cause.

The train of thought is the following:

* There is a difference between the behaviour of the fstab generator and mount units that we're not aware of that is possibly the key bug; this difference did not exist in an older systemd version
* `pam_systemd(login:session): Failed to create session: Connection timed out` appearing was a nice repro to observe that difference
* https://github.com/systemd/systemd/pull/7102 might make that error go away (I haven't had a chance to test that yet), thus possibly removing my chance to repro but the underlying problematic difference between fstab processing and mount unit behaviour might still exist

But I'm not very sure about it.

From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hostname error check for fetch-ec2 job
Date: Tue, 02 Jun 2015 00:54:57 +0000
Message-ID: <8126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8126
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a hostname generated from EC2 exceeds 64 characters, the job fails
obscurely and ssh keys aren't installed, leaving the instance unusable.
If setting hostname fails, carry on and log a message that you can
inspect when instance is running.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8126
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

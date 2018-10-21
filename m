From: "wilkis3" <wilkis3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sun, 21 Oct 2018 17:14:27 +0000
Message-ID: <48319.c431686437@nixpkgs.nixlore.dev>
In-Reply-To: <48319@nixpkgs.nixlore.dev>
References: <48319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48319#issuecomment-431686437
X-GitHub-Login: wilkis3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The integrity check doesn't like the file lib/private/Mail/Mailer.php.
They expected an other hash.

Line 277 in nextcloud package:
```
$binaryPath = \OC_Helper::findBinaryPath('sendmail');
```
Line 277 in github repo (tag: 14.0.3):
```
$binaryPath = '/usr/sbin/sendmail';
```

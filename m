From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 14:06:02 +0000
Message-ID: <43692.c406288114@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#issuecomment-406288114
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just reverted d68322504a53d72eae29dca959936f544f54672a because this was giving evaluation errors. It is very weird because I though OfBorg would cover everything. It looks like both Haskell & Perl may still be using some broken aliases.

> Yeah, I wonder if we should revert this. No hashes should change as a result of this PR, @matthewbauer.

I hope we don't have to do that. All of the hash changes were either related to removing unwanted whitespace or removing duplicate listed inputs. It appears very common for packages to do something weird like ```buildInputs = [ lvm2 devicemapper ];``` Not sure how we should handle that but it seems very unlikely they were actually wanting ```buildInputs = [ lvm2 lvm2 ];```. I restored a few in 4ed7a4b993d3e03e16eb5dbe0f1ea3061d2eb475 (the dbus.out ones might actually be legitimate though). It seems more effective to just make sure everything that was building still builds on Hydra than going through each individual changed hash and restoring it.

Here is the full list of what has changed:


- bareos
- python27Packages.nixpart0
- sambaFull
- samba4Full
- draftsight

All of the others in https://gist.github.com/GrahamcOfBorg/0d8b33ede1f4e2442d148feaffb43528/raw/77b80187e2c8e4b78cffc367d14dff298234310c/Changed%2520Paths should just be moved aliases.

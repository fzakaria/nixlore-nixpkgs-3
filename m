From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin: sa-learn command does not work
Date: Sat, 16 Sep 2017 09:27:59 +0000
Message-ID: <29414.c329957380@nixpkgs.nixlore.dev>
In-Reply-To: <29414@nixpkgs.nixlore.dev>
References: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414#issuecomment-329957380
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I run it manually (as a user who is a member of the spamd group)

i want to have support for virtual users for nixcloud.email mainly:

* each virtual user has its own bayes database and the 
* learning is triggered based on read emails in the `.Spam` directory so i will basically only learn `spam` this way
* learning ham is triggered by the `inbox/cur` directory, so all emails in that folder have been read and are considered ham

now i need to know this from you:

* do you have PAM users (no virtual users) and want to learn there?
* do you also have virtual users and how do you run the script for them, either: one spamassassin database for all of them on the complete server or also one database per user

sa-learn already knows the siteconfigpath variable but unlike spamd, for which we create the systemd job, we can't put the 'dynamic' path, the environment, into pkgs.spamassassin and i'm currently thinking if we add a `sa-learn-nixos` which has modified behaviour or in which other way we can pass the 'current environment' to `sa-learn`.

if you have any desires on where i should take this, please give me some feedback.

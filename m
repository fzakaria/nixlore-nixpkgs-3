From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto service default config is insecure
Date: Wed, 05 Jul 2017 08:09:35 +0000
Message-ID: <27130.c313032974@nixpkgs.nixlore.dev>
In-Reply-To: <27130@nixpkgs.nixlore.dev>
References: <27130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27130#issuecomment-313032974
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this fix is within the spirit of the Mosquitto project. The Mosquitto project makes it easy to get started with the service, but you are now throwing that away too. 

The way I would like to see it work is to have a boolean option "insecure" where true means the behavior as it was before the PR. 

Additionally, when the password file is not set, a helpful hint is given pointing at the insecure option with a big warning about the security implications as well as the option for setting the password file to a real secure configuration.

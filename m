From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Mon, 02 Jul 2018 19:45:08 +0000
Message-ID: <42677.c401913007@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#issuecomment-401913007
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil The exact time that the environment variables are set depends on where they are defined. You are correct that, if they are set in `~/.xsession`, then they will not be available at the time the script is run. This can be solved by either:

- move the sourcing `~/.xsession` at the beginning
- defining your environment variables elsewhere, such as /etc/profile (this is can be used in NixOS by setting `environment.sessionVariables`. However this doesn't allow you to have different per-user values (e.g. user A wants `XDG_DATA_HOME` to be `~/.local/share`, and user B wants `XDG_DATA_HOME` to be `~/.hidden/local/share`)

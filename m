From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_cli is totally broken with the default wpa_supplicant settings
Date: Sun, 13 Mar 2016 09:52:55 +0000
Message-ID: <9466.c195925900@nixpkgs.nixlore.dev>
In-Reply-To: <9466@nixpkgs.nixlore.dev>
References: <9466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9466#issuecomment-195925900
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you are using declarative network definitions wpa_{cli,gui} works for all tasks not writing to the config file, e.g. connecting to networks temporarily, reassociating, disconnecting, switching networks. If no networks are declared you have to specify the whole /etc/wpa_supplicant.conf yourself and will not be touched by the module. (#12172)

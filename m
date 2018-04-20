From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Fri, 20 Apr 2018 08:47:52 +0000
Message-ID: <39142.c383029661@nixpkgs.nixlore.dev>
In-Reply-To: <39142@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#issuecomment-383029661
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the manpage: `NetworkManager will execute scripts in the /etc/NetworkManager/dispatcher.d directory or subdirectories in alphabetical order in response to network events. Each script should be a regular executable file owned by root. Furthermore, it must not be writable by group or other, and not setuid.`. Seems like I have some setting making /etc/ 777 since I have a similar problem in https://github.com/NixOS/nixpkgs/issues/39189

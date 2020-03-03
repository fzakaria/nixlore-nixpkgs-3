From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: socket unit restart logic
Date: Tue, 03 Mar 2020 15:20:39 +0000
Message-ID: <33661.c594005441@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661#issuecomment-594005441
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp If you change the ports being listened on or the path of a unix socket and you use socket activation then only the `.socket` unit is changed and for the service to get the new socket it needs to be restarted.

From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container network interfaces dependency loop
Date: Thu, 19 Dec 2019 18:25:36 +0000
Message-ID: <75951.c567606226@nixpkgs.nixlore.dev>
In-Reply-To: <75951@nixpkgs.nixlore.dev>
References: <75951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75951#issuecomment-567606226
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, for my _specific_ case, systemd-nspawn in the container ExecStart is what provides the host veth, which means that the host veth needs to/can be be configured immediately after nspawn starts running, but before it finishes or times out. (I'm not sure how exactly it works but I'm assuming it stops blocking with respect to systemd service queueing when the contianer comes up somehow.)

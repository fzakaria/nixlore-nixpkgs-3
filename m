From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protect users when disabling users.mutableUsers
Date: Tue, 24 Jan 2017 16:05:30 +0000
Message-ID: <22082.c274847877@nixpkgs.nixlore.dev>
In-Reply-To: <22082@nixpkgs.nixlore.dev>
References: <22082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22082#issuecomment-274847877
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so we should require that root has an SSH key *or* at least one wheel user has a password, unless `security.pam.enableSSHAgentAuth` is enabled (because then you can `sudo` using the ssh-agent).

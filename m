From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 13:30:15 +0000
Message-ID: <15226.c217154873@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217154873
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc: Yeah, would probably be less racy, because if some of the pids acquired by the for loop terminates in-between, the kill will fail.

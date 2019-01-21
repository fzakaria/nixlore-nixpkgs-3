From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell: ping: socket: Operation not permitted
Date: Mon, 21 Jan 2019 15:46:46 +0000
Message-ID: <54401.c456117530@nixpkgs.nixlore.dev>
In-Reply-To: <54401@nixpkgs.nixlore.dev>
References: <54401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54401#issuecomment-456117530
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the actual problem here is that at this moment, packages like `iputils` don't have any kind of metadata that would list what kind of privileges or permissions binaries inside of them need. So, creating such format and making both `buildFHSUserEnv` and NixOS `security.wrappers` consume it would be the plan in such case.

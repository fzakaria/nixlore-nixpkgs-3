From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 12:20:20 +0000
Message-ID: <25057.c296175973@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296175973
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to fix this in nixops by instead of generating a huge `system.activationScripts.nixops-keys` script, rather put the huge part into its own file and source it from the activation script.

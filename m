From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: System configuration
Date: Mon, 06 Jun 2016 10:02:09 +0000
Message-ID: <16000.c223917313@nixpkgs.nixlore.dev>
In-Reply-To: <16000@nixpkgs.nixlore.dev>
References: <16000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16000#issuecomment-223917313
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch How can it be complete if it is not possible to set all properties of the system (this includes settings using interfaces like setfacl under the hood, etc.? I don't subscribe to the theory that one should draw an arbitrary line somewhere and say that managing "desktop wallpapers" is not part of configuration management; it is. If a solution is not able to manage such settings in some way, then it's simply an incomplete system. In the case of users, I am not sure what the interaction is between NixOS's declarative users and setting the permissions of home dirs via e.g. setfacl. 

In theory one should be able to override the `users` module to make a `myusers` module, and then use that to do the actual setfacl commands.

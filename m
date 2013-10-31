From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Thu, 31 Oct 2013 09:13:50 +0000
Message-ID: <1076.c27471307@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-27471307
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker This is because root.password is set to an empty string by default, not null (to not change old NixOS behavior). Since `user.password` overrides `user.passwordFile`, we get the situation you describe. Do you have any idea on how to make `user.password` into a tri-state option instead of using a combination of `password = null`, `password = mypassword` and `passwordFile = mypasswordfile`?

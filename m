From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Cloud image breaks sudo on upgrade to 19.03
Date: Fri, 26 Apr 2019 05:00:46 +0000
Message-ID: <60177.c486926226@nixpkgs.nixlore.dev>
In-Reply-To: <60177@nixpkgs.nixlore.dev>
References: <60177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60177#issuecomment-486926226
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Have you enabled [Google OS Login](https://cloud.google.com/compute/docs/instances/managing-instance-access) on your instance?

@matthewbauer I think, in this case, `security.googleOsLogin.enable` is set to true after an upgrade. So it will be a good try to add `enable-oslogin: true` to instance metadata in order to unlock the instance.

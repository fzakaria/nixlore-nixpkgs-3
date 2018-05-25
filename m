From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant fails to load when component doesn't have dependencies
Date: Fri, 25 May 2018 11:31:07 +0000
Message-ID: <41028.c392024614@nixpkgs.nixlore.dev>
In-Reply-To: <41028@nixpkgs.nixlore.dev>
References: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028#issuecomment-392024614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are definitely others, with the most notable one being the history component which depends on the recorder component which requires the SQLAlchemy package.
There is currently no way of detecting these dependencies in `parse-requirements.py`. However, it is possible using the `DEPENDENCIES` list exported by each component, see e.g. https://github.com/home-assistant/home-assistant/blob/0.69.1/homeassistant/components/notify/matrix.py#L21. This would require downloading the Home Assistant source tarball, importing each component and looking up its dependencies in `parse-requirements.py`. There is https://github.com/home-assistant/home-assistant/blob/0.69.1/script/gen_requirements_all.py which can serve as a guide on how to do that.

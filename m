From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Sat, 27 Jan 2018 21:14:34 +0000
Message-ID: <34188.c361015772@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-361015772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for testing @Mounium! I'm glad you didn't encounter any problems.

Maybe we should start creating a mapping `"component" -> [ python packages ]` or generate it from [requirements_all.txt](https://github.com/home-assistant/home-assistant/blob/master/requirements_all.txt). This should only include the components for which all dependencies are packaged in Nixpkgs. This way, we could automatically generate a list of dependencies from `services.home-assistant.config` and use this list as `extraPackages`.
And then, the modules could go into `python-packages.nix` just as normal.
I personally wouldn't want hass to pull in dependencies dynamically, because this is completely against Nix's principles, doesn't go well with rollbacks etc.

For the time being, I think it would be nice to mention tested (whether working or not) components in this thread, together with their dependencies. But feel free to write above-mentioned script for generating the mapping :)

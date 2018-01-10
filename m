From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Wed, 10 Jan 2018 09:47:13 +0000
Message-ID: <33675.c356552985@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-356552985
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to prevent home-assistant from later pulling in dependencies, we could maybe replace the function [install_package()](https://github.com/home-assistant/home-assistant/blob/543e8bb62ed8e8f91d38d486ad2d0cc0727c8ced/homeassistant/util/package.py#L20) by something like
```py
def install_package(package: str, upgrade: bool=True,
                    target: Optional[str]=None,
                    constraints: Optional[str]=None) -> bool:
    return check_package_exists(package)
```
I haven't tested this though.
There also seems to be the option `skip_pip`, e.g. [here](https://github.com/home-assistant/home-assistant/blob/8111e3944c2b5d2bbbf9e147fb0bb856283fea9f/homeassistant/bootstrap.py#L42). I guess it can be triggered using [--skip-pip](https://github.com/home-assistant/home-assistant/blob/4e91e6d103a2bc3922300737775f59749eecb263/homeassistant/__main__.py#L112)

Also, I think there should be an option to specify additional components, which also requires the possibility to specify additional dependencies.

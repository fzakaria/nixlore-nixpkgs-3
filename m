From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 09:11:35 +0000
Message-ID: <38577.c379534290@nixpkgs.nixlore.dev>
In-Reply-To: <38577@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#issuecomment-379534290
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `extraPackages = ps: [ pkgs.python36Packages.python_openzwave ];`

That shoud be `extraPackages = ps: with ps; [ python_openzwave pydispatcher ];`.
However, after running `pkgs/servers/home-assistant/parse-requirements.py`, these dependencies will be added automatically when using the `services.home-assistant.config` option or `extraComponents = [ "zwave" ]`.

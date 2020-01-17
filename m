From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 21:44:08 +0000
Message-ID: <77837.c575806179@nixpkgs.nixlore.dev>
In-Reply-To: <77837@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#issuecomment-575806179
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonImportsCheck` will essentially do `python -c 'import $MODULE_PATH'` for each item. This will catch stuff such as namespace issues or some missing dependency issues. It's to give a little more validity that the package would be able to work in a normal workflow. 

EDIT: However, unit tests are a much better measure to ensure the packages are internally correct and usable.

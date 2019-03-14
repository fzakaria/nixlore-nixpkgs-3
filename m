From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weboob: fix build
Date: Thu, 14 Mar 2019 17:07:05 +0000
Message-ID: <57555.c472967018@nixpkgs.nixlore.dev>
In-Reply-To: <57555@nixpkgs.nixlore.dev>
References: <57555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57555#issuecomment-472967018
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  to follow DRY, use something like

>```
>google_api_python_client = let
>  google_api_python_client = callPackage ...
>in if isPy3k then google_api_python_client else
>  google_api_python_client.overridePythonAttrs { ... };
> ```

Yep, that's what I thought you had in mind :+1:

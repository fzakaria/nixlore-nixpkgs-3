From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 10:06:00 +0000
Message-ID: <38577.rc179942524@nixpkgs.nixlore.dev>
In-Reply-To: <38577.rc179942490@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev> <38577.rc179942490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#discussion_r179942524
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -64,9 +63,11 @@ def name_to_attr_path(req):
> [...]
>      # E.g. python-mpd2 is actually called python3.6-mpd2
>      # instead of python-3.6-python-mpd2 inside Nixpkgs
> -    if req.startswith('python-'):
> +    if req.startswith('python-') or req.startswith('python_'):
>          names.append(req[len('python-'):])
>      for name in names:
> +        # treat "-" and "_" equally
> +        name = re.sub('[-_]', '[-_]', name)

Yeah, because I need to replace both, - and _, at the same time. I don't think `string.replace()` can do that.

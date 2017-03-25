From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Sat, 25 Mar 2017 17:07:38 +0000
Message-ID: <14237.c289225226@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#issuecomment-289225226
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly this sdk doesn't provide any importable module, is therefore not a Python library but an application and thus does not belong in `python-packages.nix` but elsewhere in the Nixpkgs tree.

Edit:

So @chris-martin explained it:
> Sorry, I guess this calls for some additional background explanation.

> App Engine is kind of weird as far as Python stuff goes. It provides some core libraries and expects the rest of your dependencies to be included in your app, so you don't set up PYTHONPATH for it. When you deploy to App Engine in production, you ship an artifact that contains your code as well as any third-party libraries you're using. The dev appserver mirrors that process; when you run dev_appserver.py path-to-your-app, that script is responsible for setting up PYTHONPATH to include your app as well as the libraries that are built into the App Engine platform.

> The SDK isn't packaged as a Python library (no setup.py) because it's mostly designed to be used just by unzipping the SDK and running the scripts in it. I shoved it into pythonPackages here, though, because there are a few instances where it makes sense to treat it that way. For example, gae-secure-scaffold comes with a test Python script that imports dev_appserver to call fix_sys_path().

> Maybe some/all of this belongs in comments?

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] All available translations added for libreoffice-fresh and libreoffice-still
Date: Thu, 22 Aug 2019 10:29:37 +0000
Message-ID: <67128.c523846474@nixpkgs.nixlore.dev>
In-Reply-To: <67128@nixpkgs.nixlore.dev>
References: <67128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67128#issuecomment-523846474
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Would this be done by just editing libreoffice/wrapper.nix and committing it?

I guess it is a bit more complicated.

Step 1. We would need to buld translations in a way that won't lead to all users having all the translations because of dependncies. At least a multi-output build with all translations in an extra output (I am not sure having a hundred of outputs is something we normally do with Nix); if easy, having an auto-generated list of a hundred independent packages might be a plus.

Step 2. Find out how to make LibreOffice discover translations not in its installation path.

Step 3. Add the results of step 2 to wrapper (maybe with a small patch for the LibreOffice itself…)

From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Mon, 13 Apr 2020 08:35:12 +0000
Message-ID: <85021.c612808009@nixpkgs.nixlore.dev>
In-Reply-To: <85021@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#issuecomment-612808009
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien
Simply using `buildDotnetPackage` results in build failure as below.

> The default XML namespace of the project must be the MSBuild XML namespace. If the project is authored in the MSBuild 2003 format, please add xmlns="http://schemas.microsoft.com/developer/msbuild/2003" to the <Project> element. If the project has been authored in the old 1.0 or 1.2 format, please convert it to MSBuild 2003 format.

Seems the format of project file is too new for `mono` `xbuild`. And if you add `xmlns` as the description, it will produce more errors about unrecognized attributes.

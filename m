From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sourceRoot` requires specifing the base directory?
Date: Mon, 09 Mar 2020 09:51:39 +0000
Message-ID: <31172.c596430923@nixpkgs.nixlore.dev>
In-Reply-To: <31172@nixpkgs.nixlore.dev>
References: <31172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31172#issuecomment-596430923
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be worth documenting the fact that you will have to use ```"source"``` in ```sourceRoot``` to specify a relative path. Right now the documentation only states:

    After running unpackPhase, the generic builder changes the current directory to the
    directory created by unpacking the sources. If there are multiple source directories, 
    you should set sourceRoot to the name of the intended directory. 
    Alternatively to setting sourceRoot, you can set setSourceRoot to a shell command 
    to be evaluated by the unpack phase after the sources have been unpacked. This 
    command must set sourceRoot.

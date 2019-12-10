From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook without GST (or GRL): makeWrapper doesn't understand the arg GI_TYPELIB_PATH
Date: Tue, 10 Dec 2019 18:25:50 +0000
Message-ID: <75443.c564167541@nixpkgs.nixlore.dev>
In-Reply-To: <75443@nixpkgs.nixlore.dev>
References: <75443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75443#issuecomment-564167541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right you are doing `makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];` but bash needs the value quoted for the array items to be quoted.

From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: improvements
Date: Sat, 10 Oct 2015 18:30:56 +0000
Message-ID: <10308.c147114824@nixpkgs.nixlore.dev>
In-Reply-To: <10308@nixpkgs.nixlore.dev>
References: <10308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10308#issuecomment-147114824
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example of improvement it could bring:

was:

```
runCommand name {
  inherit build;
  inherit meta;

  nativeBuildInputs = [ makeWrapper lndir ];

  dontPatchELF = true;
  dontStrip = true;

} 
(let
  buildWithPlugins = buildEnv {
    name = "thunar-build-with-plugins";
    paths = [ build ] ++ thunarPlugins;
  };

in ''
  mkdir -p $out
  pushd ${buildWithPlugins} > /dev/null
  for d in `find . -maxdepth 1 -name "*" -printf "%f\n" | tail -n+2`; do
    ln -s "${buildWithPlugins}/$d" "$out/$d"
  done
  popd > /dev/null

  ${replaceLnExeListWithWrapped "$out/bin" [ "thunar" "thunar-settings" ] [
    "--set THUNARX_MODULE_DIR \"${buildWithPlugins}/lib/thunarx-2\""
  ]}
'')
```

now could be:

```
buildEnv {
  inherit name;
  inherit build;
  inherit meta;

  paths = [ build ] ++ thunarPlugins;

  nativeBuildInputs = [ makeWrapper lndir ];

  dontPatchELF = true;
  dontStrip = true;

  postBuild = ''
    ${replaceLnExeListWithWrapped "$out/bin" [ "thunar" "thunar-settings" ] [
      "--set THUNARX_MODULE_DIR \"$out/lib/thunarx-2\""
    ]}
  '';
}
```

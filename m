From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchs3: allow to name the derivation output
Date: Tue, 01 May 2018 23:26:27 +0000
Message-ID: <39823.c385819728@nixpkgs.nixlore.dev>
In-Reply-To: <39823@nixpkgs.nixlore.dev>
References: <39823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39823#issuecomment-385819728
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! TIL that `fetchs3` is in nixpkgs. At LumiGuide I've been using the following for some time:

```nix
{
  fetchS3 = {path, sha256, accessKeyId, secretAccessKey, region}:
    previous.runCommand (baseNameOf path) {
      inherit path;
      AWS_ACCESS_KEY_ID     = accessKeyId;
      AWS_SECRET_ACCESS_KEY = secretAccessKey;
      AWS_DEFAULT_REGION    = region;
      outputHashMode = "flat";
      outputHashAlgo = "sha256";
      outputHash     = sha256;
    } ''${final.awscli}/bin/aws s3 cp "s3://$path" "$out"'';
}
```

I'll be replacing that with `fetchs3`. But first a few issues need to be fixed:

* If I specify `credentials` but don't specify `session_token` I get the following error:
```
error: attribute 'session_token' missing, at 
nixpkgs/pkgs/build-support/fetchs3/default.nix:16:25
```

we should probably define `credentialAttrs` as follows:

```nix
let
  credentialAttrs = stdenvNoCC.lib.optionalAttrs (credentials != null) (with credentials; {
    AWS_ACCESS_KEY_ID = access_key_id;
    AWS_SECRET_ACCESS_KEY = secret_access_key;
    AWS_SESSION_TOKEN = session_token ? null;
  });
in 
```

* I see that the `region` argument is not used. Shouldn't the following environment variable be set: `AWS_DEFAULT_REGION = region;`?

From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfs-0.4.8-gxdeps broken on unstable
Date: Fri, 07 Apr 2017 10:17:59 +0000
Message-ID: <24704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24704
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
builder for ‘/nix/store/5ddk7j9rn3fn5p9n4x0lk0lahssq88rh-ipfs-0.4.8-gxdeps.drv’ failed with exit code 1
```

(Long trace below)

### Steps to reproduce

I guess trying to install `ipfs` on latest unstable won't work, because I just sucessfully updated `ipfs` on two debian machines - so I'm not sure whether this is a nixos-only problem?

## Technical details

* System: 17.09pre104652.08c87ee (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09pre105060.0a6a06346a"

```
building path(s) ‘/nix/store/34p4sxsmn8gd7crs033nacc0jkj5wca9-ipfs-0.4.8-gxdeps’
unpacking sources
unpacking source archive /nix/store/yr4yypmxs914s7iq71pjgrj39wv8glsd-go-ipfs-8e7484ed794d1aecb3e773e9003ae64c7b78bb87-src
source root is go-ipfs-8e7484ed794d1aecb3e773e9003ae64c7b78bb87-src
building
installing package: go-ipfs-0.4.8
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUcwSMCpq7FkigCNDmdQYgPQ6B4WdegeWGLXxsxr5sfSW&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmUcwSMCpq7FkigCNDmdQYgPQ6B4WdegeWGLXxsxr5sfSW after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRg1gKTHzc3CZXSKzem8aR4E3TubFhbgXwfVuWnSK5CC5&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmRg1gKTHzc3CZXSKzem8aR4E3TubFhbgXwfVuWnSK5CC5 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmczzCMvJ3HV57WBKDy8b4ucp7quT325JjDbixYRS5Pwvv&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmczzCMvJ3HV57WBKDy8b4ucp7quT325JjDbixYRS5Pwvv after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmdYwCmx8pZRkzdcd8MhmLJqYVoVTC1aGsy5Q4reMGLNLg&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmdYwCmx8pZRkzdcd8MhmLJqYVoVTC1aGsy5Q4reMGLNLg after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmV5gPoRsjN1Gid3LMdNZTyfCtP2DsvqEbMAmz82RmmiGk&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmV5gPoRsjN1Gid3LMdNZTyfCtP2DsvqEbMAmz82RmmiGk after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmdaC21UyoyN3t9QdapHZfsaUo3mqVf5p4CEuFaYVFqwap&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmdaC21UyoyN3t9QdapHZfsaUo3mqVf5p4CEuFaYVFqwap after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZMqv6hzUGd6uA2E7SarfkhA6SLfJAoNaHmjz6VdK9qHV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZMqv6hzUGd6uA2E7SarfkhA6SLfJAoNaHmjz6VdK9qHV after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXZEfbEv9sXG9JnLoMNhREDMDgkq5Jd7uWJ7d77VJ4pxn&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmXZEfbEv9sXG9JnLoMNhREDMDgkq5Jd7uWJ7d77VJ4pxn after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmQ3UABWTgK78utKeiVXaH9BrjC7Ydn1pRuwqnWHT3p4zh&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmQ3UABWTgK78utKeiVXaH9BrjC7Ydn1pRuwqnWHT3p4zh after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmYnf27kzqR2cxt6LFZdrAFJuQd6785fTkBvMuEj9EeRxM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmYnf27kzqR2cxt6LFZdrAFJuQd6785fTkBvMuEj9EeRxM after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaFNtBAXX4nVMQWbUqNysXyhevUj1k4B1y5uS45LC7Vw9&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaFNtBAXX4nVMQWbUqNysXyhevUj1k4B1y5uS45LC7Vw9 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmX3QZ5jHEPidwUrymXV1iSCSUhdGxj15sm2gP4jKMef7B&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmX3QZ5jHEPidwUrymXV1iSCSUhdGxj15sm2gP4jKMef7B after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWjRodbcZFKe5tMN7poEx3izym6osrLSnTLf9UjJZBbs&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeWjRodbcZFKe5tMN7poEx3izym6osrLSnTLf9UjJZBbs after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmQfeKxQtBN721pekQh6Jq24adFUjnU65YdY3GNczfuG2T&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmQfeKxQtBN721pekQh6Jq24adFUjnU65YdY3GNczfuG2T after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmbBhyDKsY4mbY6xsKt3qu9Y7FPvMJ6qbD8AMjYYvPRw1g&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmbBhyDKsY4mbY6xsKt3qu9Y7FPvMJ6qbD8AMjYYvPRw1g after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaHHmfEozrrotyhyN44omJouyuEtx6ahddqV6W5yRaUSQ&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaHHmfEozrrotyhyN44omJouyuEtx6ahddqV6W5yRaUSQ after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPGxZ1DP2w45WcogpW1h43BvseXbfke9N91qotpoQcUeS&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPGxZ1DP2w45WcogpW1h43BvseXbfke9N91qotpoQcUeS after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZvZSVtvxak4dcTkhsQhqd1SQ6rg5UzaSTu62WfWKjj93&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZvZSVtvxak4dcTkhsQhqd1SQ6rg5UzaSTu62WfWKjj93 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaeHSCBd9XjXxmgHEiKkHtLcMCb2eZsPLKT7bHgBfBkqw&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaeHSCBd9XjXxmgHEiKkHtLcMCb2eZsPLKT7bHgBfBkqw after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaoxFZcgwGyoB57pCYQobejLoNgqaA6trr3zxxrbm4UXe&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaoxFZcgwGyoB57pCYQobejLoNgqaA6trr3zxxrbm4UXe after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXs1igHHEaUmMxKtbP8Z9wTjitQ75sqxaKQP4QgnLN4nn&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmXs1igHHEaUmMxKtbP8Z9wTjitQ75sqxaKQP4QgnLN4nn after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSpJByNKFX1sCsHBEp3R73FL4NF6FnQTEGyNAXHm2GS52&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmSpJByNKFX1sCsHBEp3R73FL4NF6FnQTEGyNAXHm2GS52 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmNPv1yzXBqxzqjfTzHCeBoicxxZgHzLezdY2hMCZ3r6EU&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmNPv1yzXBqxzqjfTzHCeBoicxxZgHzLezdY2hMCZ3r6EU after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=Qmckyn4Mo9brRGEWkVKbKGx7VG6qxKbsPfg8mTGmqtkpc9&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch Qmckyn4Mo9brRGEWkVKbKGx7VG6qxKbsPfg8mTGmqtkpc9 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUaGhKyLgTuYDdQsbKST1tYr2CVoix59rqaxdxqk2UbfK&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmUaGhKyLgTuYDdQsbKST1tYr2CVoix59rqaxdxqk2UbfK after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSF8fPo3jgVBAy8fpdjjYqgG87dkJgUprRBHRd2tmfgpP&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmSF8fPo3jgVBAy8fpdjjYqgG87dkJgUprRBHRd2tmfgpP after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSk46nSD78YiuNojYMS8NW6hSCjH95JajqqzzoychZgef&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmSk46nSD78YiuNojYMS8NW6hSCjH95JajqqzzoychZgef after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmYDscK7dmdo2GZ9aumS8s5auUUAH5mR1jvj5pYhWusfK7&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmYDscK7dmdo2GZ9aumS8s5auUUAH5mR1jvj5pYhWusfK7 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmbZ6Cee2uHjG7hf19qLHppgKDRtaG4CVtMzdmK9VCVqLu&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmbZ6Cee2uHjG7hf19qLHppgKDRtaG4CVtMzdmK9VCVqLu after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWJwi61vii5g8zQUB9UGegfUbmhTKHgeDFP9XuSp5jZ4&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeWJwi61vii5g8zQUB9UGegfUbmhTKHgeDFP9XuSp5jZ4 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPJUtEJsm5YLUWhF6imvyCH8KZXRJa9Wup7FDMwTy5Ufz&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPJUtEJsm5YLUWhF6imvyCH8KZXRJa9Wup7FDMwTy5Ufz after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmTGLHiFMABaPXGAJMA2tu3DXkaFLTxkQXKeowp2jMqvEk&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmTGLHiFMABaPXGAJMA2tu3DXkaFLTxkQXKeowp2jMqvEk after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXuBJ7DR6k3rmUEKtvVMhwjmXDuJgXXPUt4LQXKBMsU93&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmXuBJ7DR6k3rmUEKtvVMhwjmXDuJgXXPUt4LQXKBMsU93 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZRjKbHa6DenStpQJFiaPcEwkZqrx7TH6xTf342LDU3qM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZRjKbHa6DenStpQJFiaPcEwkZqrx7TH6xTf342LDU3qM after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPSBJL4momYnE7DcUyk2DVhD6rH488ZmHBGLbxNdhU44K&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPSBJL4momYnE7DcUyk2DVhD6rH488ZmHBGLbxNdhU44K after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=Qme1g4e3m2SmdiSGGU3vSWmUStwUjc5oECnEriaK9Xa1HU&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch Qme1g4e3m2SmdiSGGU3vSWmUStwUjc5oECnEriaK9Xa1HU after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmWUswjn261LSyVxWAEpMVtPdy8zmKBJJfBpG3Qdpa8ZsE&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmWUswjn261LSyVxWAEpMVtPdy8zmKBJJfBpG3Qdpa8ZsE after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmVYxfoJQiZijTgPNHCHgHELvQpbsJNTg6Crmc3dQkj3yy&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmVYxfoJQiZijTgPNHCHgHELvQpbsJNTg6Crmc3dQkj3yy after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZ4Qi3GaRbjcx28Sme5eMH7RQjGkt8wHxt2a65oLaeFEV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZ4Qi3GaRbjcx28Sme5eMH7RQjGkt8wHxt2a65oLaeFEV after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmfJHywXQu98UeZtGJBQrPAR6AtmDjjbe3qjTo9piXHPnx&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmfJHywXQu98UeZtGJBQrPAR6AtmDjjbe3qjTo9piXHPnx after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRWDav6mzWseLWeYfVd5fvUKiVe9xNH29YfMF438fG364&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmRWDav6mzWseLWeYfVd5fvUKiVe9xNH29YfMF438fG364 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmV3NSS3A1kX5s28r7yLczhDsXzkgo65cqRgKFXYunWZmD&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmV3NSS3A1kX5s28r7yLczhDsXzkgo65cqRgKFXYunWZmD after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmTKsRYeY4simJyf37K93juSq75Lo8MVCDJ7owjmf46u8W&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmTKsRYeY4simJyf37K93juSq75Lo8MVCDJ7owjmf46u8W after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmWi28zbQG6B1xfaaWx5cYoLn3kBFU6pQ6GWQNRV5P6dNe&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmWi28zbQG6B1xfaaWx5cYoLn3kBFU6pQ6GWQNRV5P6dNe after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPG2kW5t27LuHgHnvhUwbHCNHAt2eUcb4gPHqofrESUdB&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPG2kW5t27LuHgHnvhUwbHCNHAt2eUcb4gPHqofrESUdB after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmcyaFHbyiZfoX5GTpcqqCPYmbjYNAhRDekXSJPFHdYNSV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmcyaFHbyiZfoX5GTpcqqCPYmbjYNAhRDekXSJPFHdYNSV after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWQMDa5dSdP4n8WDeoY5z8L2EKVqF4ZvK4VEHsLqXsGu&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeWQMDa5dSdP4n8WDeoY5z8L2EKVqF4ZvK4VEHsLqXsGu after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUA1aACeXdawsoHqutU4ozwrYGduFSQEz6n1hqXuE9i8k&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmUA1aACeXdawsoHqutU4ozwrYGduFSQEz6n1hqXuE9i8k after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmU1N5xVAUXgo3XRTt6GhJ2SuJEbxj2zRgMS7FpjSR2U83&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmU1N5xVAUXgo3XRTt6GhJ2SuJEbxj2zRgMS7FpjSR2U83 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeiMCBkYHxkDkDfnDadzz4YxY5ruL5Pj499essE4vRsGM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeiMCBkYHxkDkDfnDadzz4YxY5ruL5Pj499essE4vRsGM after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRPFbahurzFXhEcDJHjkAT3TiN8XktDZhgrteHSeAWiuz&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmRPFbahurzFXhEcDJHjkAT3TiN8XktDZhgrteHSeAWiuz after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRg1gKTHzc3CZXSKzem8aR4E3TubFhbgXwfVuWnSK5CC5&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmRg1gKTHzc3CZXSKzem8aR4E3TubFhbgXwfVuWnSK5CC5 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmV5gPoRsjN1Gid3LMdNZTyfCtP2DsvqEbMAmz82RmmiGk&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmV5gPoRsjN1Gid3LMdNZTyfCtP2DsvqEbMAmz82RmmiGk after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmdaC21UyoyN3t9QdapHZfsaUo3mqVf5p4CEuFaYVFqwap&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmdaC21UyoyN3t9QdapHZfsaUo3mqVf5p4CEuFaYVFqwap after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUcwSMCpq7FkigCNDmdQYgPQ6B4WdegeWGLXxsxr5sfSW&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmUcwSMCpq7FkigCNDmdQYgPQ6B4WdegeWGLXxsxr5sfSW after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmX3QZ5jHEPidwUrymXV1iSCSUhdGxj15sm2gP4jKMef7B&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmX3QZ5jHEPidwUrymXV1iSCSUhdGxj15sm2gP4jKMef7B after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmczzCMvJ3HV57WBKDy8b4ucp7quT325JjDbixYRS5Pwvv&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmczzCMvJ3HV57WBKDy8b4ucp7quT325JjDbixYRS5Pwvv after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWjRodbcZFKe5tMN7poEx3izym6osrLSnTLf9UjJZBbs&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeWjRodbcZFKe5tMN7poEx3izym6osrLSnTLf9UjJZBbs after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmdYwCmx8pZRkzdcd8MhmLJqYVoVTC1aGsy5Q4reMGLNLg&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmdYwCmx8pZRkzdcd8MhmLJqYVoVTC1aGsy5Q4reMGLNLg after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmQfeKxQtBN721pekQh6Jq24adFUjnU65YdY3GNczfuG2T&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmQfeKxQtBN721pekQh6Jq24adFUjnU65YdY3GNczfuG2T after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmbBhyDKsY4mbY6xsKt3qu9Y7FPvMJ6qbD8AMjYYvPRw1g&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmbBhyDKsY4mbY6xsKt3qu9Y7FPvMJ6qbD8AMjYYvPRw1g after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZMqv6hzUGd6uA2E7SarfkhA6SLfJAoNaHmjz6VdK9qHV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZMqv6hzUGd6uA2E7SarfkhA6SLfJAoNaHmjz6VdK9qHV after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXZEfbEv9sXG9JnLoMNhREDMDgkq5Jd7uWJ7d77VJ4pxn&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmXZEfbEv9sXG9JnLoMNhREDMDgkq5Jd7uWJ7d77VJ4pxn after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmQ3UABWTgK78utKeiVXaH9BrjC7Ydn1pRuwqnWHT3p4zh&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmQ3UABWTgK78utKeiVXaH9BrjC7Ydn1pRuwqnWHT3p4zh after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmYnf27kzqR2cxt6LFZdrAFJuQd6785fTkBvMuEj9EeRxM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmYnf27kzqR2cxt6LFZdrAFJuQd6785fTkBvMuEj9EeRxM after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaFNtBAXX4nVMQWbUqNysXyhevUj1k4B1y5uS45LC7Vw9&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaFNtBAXX4nVMQWbUqNysXyhevUj1k4B1y5uS45LC7Vw9 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSpJByNKFX1sCsHBEp3R73FL4NF6FnQTEGyNAXHm2GS52&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmSpJByNKFX1sCsHBEp3R73FL4NF6FnQTEGyNAXHm2GS52 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=Qmckyn4Mo9brRGEWkVKbKGx7VG6qxKbsPfg8mTGmqtkpc9&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch Qmckyn4Mo9brRGEWkVKbKGx7VG6qxKbsPfg8mTGmqtkpc9 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaHHmfEozrrotyhyN44omJouyuEtx6ahddqV6W5yRaUSQ&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaHHmfEozrrotyhyN44omJouyuEtx6ahddqV6W5yRaUSQ after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUaGhKyLgTuYDdQsbKST1tYr2CVoix59rqaxdxqk2UbfK&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmUaGhKyLgTuYDdQsbKST1tYr2CVoix59rqaxdxqk2UbfK after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPGxZ1DP2w45WcogpW1h43BvseXbfke9N91qotpoQcUeS&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPGxZ1DP2w45WcogpW1h43BvseXbfke9N91qotpoQcUeS after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZvZSVtvxak4dcTkhsQhqd1SQ6rg5UzaSTu62WfWKjj93&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZvZSVtvxak4dcTkhsQhqd1SQ6rg5UzaSTu62WfWKjj93 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaeHSCBd9XjXxmgHEiKkHtLcMCb2eZsPLKT7bHgBfBkqw&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaeHSCBd9XjXxmgHEiKkHtLcMCb2eZsPLKT7bHgBfBkqw after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaoxFZcgwGyoB57pCYQobejLoNgqaA6trr3zxxrbm4UXe&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmaoxFZcgwGyoB57pCYQobejLoNgqaA6trr3zxxrbm4UXe after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXs1igHHEaUmMxKtbP8Z9wTjitQ75sqxaKQP4QgnLN4nn&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmXs1igHHEaUmMxKtbP8Z9wTjitQ75sqxaKQP4QgnLN4nn after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmNPv1yzXBqxzqjfTzHCeBoicxxZgHzLezdY2hMCZ3r6EU&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmNPv1yzXBqxzqjfTzHCeBoicxxZgHzLezdY2hMCZ3r6EU after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXuBJ7DR6k3rmUEKtvVMhwjmXDuJgXXPUt4LQXKBMsU93&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmXuBJ7DR6k3rmUEKtvVMhwjmXDuJgXXPUt4LQXKBMsU93 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSF8fPo3jgVBAy8fpdjjYqgG87dkJgUprRBHRd2tmfgpP&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmSF8fPo3jgVBAy8fpdjjYqgG87dkJgUprRBHRd2tmfgpP after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSk46nSD78YiuNojYMS8NW6hSCjH95JajqqzzoychZgef&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmSk46nSD78YiuNojYMS8NW6hSCjH95JajqqzzoychZgef after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmYDscK7dmdo2GZ9aumS8s5auUUAH5mR1jvj5pYhWusfK7&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmYDscK7dmdo2GZ9aumS8s5auUUAH5mR1jvj5pYhWusfK7 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmbZ6Cee2uHjG7hf19qLHppgKDRtaG4CVtMzdmK9VCVqLu&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmbZ6Cee2uHjG7hf19qLHppgKDRtaG4CVtMzdmK9VCVqLu after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWJwi61vii5g8zQUB9UGegfUbmhTKHgeDFP9XuSp5jZ4&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeWJwi61vii5g8zQUB9UGegfUbmhTKHgeDFP9XuSp5jZ4 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZ4Qi3GaRbjcx28Sme5eMH7RQjGkt8wHxt2a65oLaeFEV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZ4Qi3GaRbjcx28Sme5eMH7RQjGkt8wHxt2a65oLaeFEV after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPJUtEJsm5YLUWhF6imvyCH8KZXRJa9Wup7FDMwTy5Ufz&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPJUtEJsm5YLUWhF6imvyCH8KZXRJa9Wup7FDMwTy5Ufz after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmTGLHiFMABaPXGAJMA2tu3DXkaFLTxkQXKeowp2jMqvEk&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmTGLHiFMABaPXGAJMA2tu3DXkaFLTxkQXKeowp2jMqvEk after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZRjKbHa6DenStpQJFiaPcEwkZqrx7TH6xTf342LDU3qM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmZRjKbHa6DenStpQJFiaPcEwkZqrx7TH6xTf342LDU3qM after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPSBJL4momYnE7DcUyk2DVhD6rH488ZmHBGLbxNdhU44K&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPSBJL4momYnE7DcUyk2DVhD6rH488ZmHBGLbxNdhU44K after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=Qme1g4e3m2SmdiSGGU3vSWmUStwUjc5oECnEriaK9Xa1HU&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch Qme1g4e3m2SmdiSGGU3vSWmUStwUjc5oECnEriaK9Xa1HU after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmWUswjn261LSyVxWAEpMVtPdy8zmKBJJfBpG3Qdpa8ZsE&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmWUswjn261LSyVxWAEpMVtPdy8zmKBJJfBpG3Qdpa8ZsE after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmVYxfoJQiZijTgPNHCHgHELvQpbsJNTg6Crmc3dQkj3yy&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmVYxfoJQiZijTgPNHCHgHELvQpbsJNTg6Crmc3dQkj3yy after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWQMDa5dSdP4n8WDeoY5z8L2EKVqF4ZvK4VEHsLqXsGu&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeWQMDa5dSdP4n8WDeoY5z8L2EKVqF4ZvK4VEHsLqXsGu after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmfJHywXQu98UeZtGJBQrPAR6AtmDjjbe3qjTo9piXHPnx&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmfJHywXQu98UeZtGJBQrPAR6AtmDjjbe3qjTo9piXHPnx after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRWDav6mzWseLWeYfVd5fvUKiVe9xNH29YfMF438fG364&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmRWDav6mzWseLWeYfVd5fvUKiVe9xNH29YfMF438fG364 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmV3NSS3A1kX5s28r7yLczhDsXzkgo65cqRgKFXYunWZmD&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmV3NSS3A1kX5s28r7yLczhDsXzkgo65cqRgKFXYunWZmD after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeiMCBkYHxkDkDfnDadzz4YxY5ruL5Pj499essE4vRsGM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmeiMCBkYHxkDkDfnDadzz4YxY5ruL5Pj499essE4vRsGM after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmTKsRYeY4simJyf37K93juSq75Lo8MVCDJ7owjmf46u8W&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmTKsRYeY4simJyf37K93juSq75Lo8MVCDJ7owjmf46u8W after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmWi28zbQG6B1xfaaWx5cYoLn3kBFU6pQ6GWQNRV5P6dNe&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmWi28zbQG6B1xfaaWx5cYoLn3kBFU6pQ6GWQNRV5P6dNe after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPG2kW5t27LuHgHnvhUwbHCNHAt2eUcb4gPHqofrESUdB&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmPG2kW5t27LuHgHnvhUwbHCNHAt2eUcb4gPHqofrESUdB after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmcyaFHbyiZfoX5GTpcqqCPYmbjYNAhRDekXSJPFHdYNSV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmcyaFHbyiZfoX5GTpcqqCPYmbjYNAhRDekXSJPFHdYNSV after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUA1aACeXdawsoHqutU4ozwrYGduFSQEz6n1hqXuE9i8k&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmUA1aACeXdawsoHqutU4ozwrYGduFSQEz6n1hqXuE9i8k after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmU1N5xVAUXgo3XRTt6GhJ2SuJEbxj2zRgMS7FpjSR2U83&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmU1N5xVAUXgo3XRTt6GhJ2SuJEbxj2zRgMS7FpjSR2U83 after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRPFbahurzFXhEcDJHjkAT3TiN8XktDZhgrteHSeAWiuz&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
retrying fetch QmRPFbahurzFXhEcDJHjkAT3TiN8XktDZhgrteHSeAWiuz after a second...
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUcwSMCpq7FkigCNDmdQYgPQ6B4WdegeWGLXxsxr5sfSW&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [1 / 51 ] parallel fetch: failed to fetch package: QmUcwSMCpq7FkigCNDmdQYgPQ6B4WdegeWGLXxsxr5sfSW: Post https://ipfs.io/api/v0/get?arg=QmUcwSMCpq7FkigCNDmdQYgPQ6B4WdegeWGLXxsxr5sfSW&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRg1gKTHzc3CZXSKzem8aR4E3TubFhbgXwfVuWnSK5CC5&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [2 / 51 ] parallel fetch: failed to fetch package: QmRg1gKTHzc3CZXSKzem8aR4E3TubFhbgXwfVuWnSK5CC5: Post https://ipfs.io/api/v0/get?arg=QmRg1gKTHzc3CZXSKzem8aR4E3TubFhbgXwfVuWnSK5CC5&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmV5gPoRsjN1Gid3LMdNZTyfCtP2DsvqEbMAmz82RmmiGk&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [3 / 51 ] parallel fetch: failed to fetch package: QmV5gPoRsjN1Gid3LMdNZTyfCtP2DsvqEbMAmz82RmmiGk: Post https://ipfs.io/api/v0/get?arg=QmV5gPoRsjN1Gid3LMdNZTyfCtP2DsvqEbMAmz82RmmiGk&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmdaC21UyoyN3t9QdapHZfsaUo3mqVf5p4CEuFaYVFqwap&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [4 / 51 ] parallel fetch: failed to fetch package: QmdaC21UyoyN3t9QdapHZfsaUo3mqVf5p4CEuFaYVFqwap: Post https://ipfs.io/api/v0/get?arg=QmdaC21UyoyN3t9QdapHZfsaUo3mqVf5p4CEuFaYVFqwap&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZMqv6hzUGd6uA2E7SarfkhA6SLfJAoNaHmjz6VdK9qHV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [5 / 51 ] parallel fetch: failed to fetch package: QmZMqv6hzUGd6uA2E7SarfkhA6SLfJAoNaHmjz6VdK9qHV: Post https://ipfs.io/api/v0/get?arg=QmZMqv6hzUGd6uA2E7SarfkhA6SLfJAoNaHmjz6VdK9qHV&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXZEfbEv9sXG9JnLoMNhREDMDgkq5Jd7uWJ7d77VJ4pxn&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [6 / 51 ] parallel fetch: failed to fetch package: QmXZEfbEv9sXG9JnLoMNhREDMDgkq5Jd7uWJ7d77VJ4pxn: Post https://ipfs.io/api/v0/get?arg=QmXZEfbEv9sXG9JnLoMNhREDMDgkq5Jd7uWJ7d77VJ4pxn&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmX3QZ5jHEPidwUrymXV1iSCSUhdGxj15sm2gP4jKMef7B&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [7 / 51 ] parallel fetch: failed to fetch package: QmX3QZ5jHEPidwUrymXV1iSCSUhdGxj15sm2gP4jKMef7B: Post https://ipfs.io/api/v0/get?arg=QmX3QZ5jHEPidwUrymXV1iSCSUhdGxj15sm2gP4jKMef7B&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWjRodbcZFKe5tMN7poEx3izym6osrLSnTLf9UjJZBbs&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [8 / 51 ] parallel fetch: failed to fetch package: QmeWjRodbcZFKe5tMN7poEx3izym6osrLSnTLf9UjJZBbs: Post https://ipfs.io/api/v0/get?arg=QmeWjRodbcZFKe5tMN7poEx3izym6osrLSnTLf9UjJZBbs&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmczzCMvJ3HV57WBKDy8b4ucp7quT325JjDbixYRS5Pwvv&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [9 / 51 ] parallel fetch: failed to fetch package: QmczzCMvJ3HV57WBKDy8b4ucp7quT325JjDbixYRS5Pwvv: Post https://ipfs.io/api/v0/get?arg=QmczzCMvJ3HV57WBKDy8b4ucp7quT325JjDbixYRS5Pwvv&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmdYwCmx8pZRkzdcd8MhmLJqYVoVTC1aGsy5Q4reMGLNLg&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [10 / 51 ] parallel fetch: failed to fetch package: QmdYwCmx8pZRkzdcd8MhmLJqYVoVTC1aGsy5Q4reMGLNLg: Post https://ipfs.io/api/v0/get?arg=QmdYwCmx8pZRkzdcd8MhmLJqYVoVTC1aGsy5Q4reMGLNLg&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmQfeKxQtBN721pekQh6Jq24adFUjnU65YdY3GNczfuG2T&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [11 / 51 ] parallel fetch: failed to fetch package: QmQfeKxQtBN721pekQh6Jq24adFUjnU65YdY3GNczfuG2T: Post https://ipfs.io/api/v0/get?arg=QmQfeKxQtBN721pekQh6Jq24adFUjnU65YdY3GNczfuG2T&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaHHmfEozrrotyhyN44omJouyuEtx6ahddqV6W5yRaUSQ&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [12 / 51 ] parallel fetch: failed to fetch package: QmaHHmfEozrrotyhyN44omJouyuEtx6ahddqV6W5yRaUSQ: Post https://ipfs.io/api/v0/get?arg=QmaHHmfEozrrotyhyN44omJouyuEtx6ahddqV6W5yRaUSQ&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=Qmckyn4Mo9brRGEWkVKbKGx7VG6qxKbsPfg8mTGmqtkpc9&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [13 / 51 ] parallel fetch: failed to fetch package: Qmckyn4Mo9brRGEWkVKbKGx7VG6qxKbsPfg8mTGmqtkpc9: Post https://ipfs.io/api/v0/get?arg=Qmckyn4Mo9brRGEWkVKbKGx7VG6qxKbsPfg8mTGmqtkpc9&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmbBhyDKsY4mbY6xsKt3qu9Y7FPvMJ6qbD8AMjYYvPRw1g&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [14 / 51 ] parallel fetch: failed to fetch package: QmbBhyDKsY4mbY6xsKt3qu9Y7FPvMJ6qbD8AMjYYvPRw1g: Post https://ipfs.io/api/v0/get?arg=QmbBhyDKsY4mbY6xsKt3qu9Y7FPvMJ6qbD8AMjYYvPRw1g&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmQ3UABWTgK78utKeiVXaH9BrjC7Ydn1pRuwqnWHT3p4zh&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [15 / 51 ] parallel fetch: failed to fetch package: QmQ3UABWTgK78utKeiVXaH9BrjC7Ydn1pRuwqnWHT3p4zh: Post https://ipfs.io/api/v0/get?arg=QmQ3UABWTgK78utKeiVXaH9BrjC7Ydn1pRuwqnWHT3p4zh&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmYnf27kzqR2cxt6LFZdrAFJuQd6785fTkBvMuEj9EeRxM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [16 / 51 ] parallel fetch: failed to fetch package: QmYnf27kzqR2cxt6LFZdrAFJuQd6785fTkBvMuEj9EeRxM: Post https://ipfs.io/api/v0/get?arg=QmYnf27kzqR2cxt6LFZdrAFJuQd6785fTkBvMuEj9EeRxM&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaeHSCBd9XjXxmgHEiKkHtLcMCb2eZsPLKT7bHgBfBkqw&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [17 / 51 ] parallel fetch: failed to fetch package: QmaeHSCBd9XjXxmgHEiKkHtLcMCb2eZsPLKT7bHgBfBkqw: Post https://ipfs.io/api/v0/get?arg=QmaeHSCBd9XjXxmgHEiKkHtLcMCb2eZsPLKT7bHgBfBkqw&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaoxFZcgwGyoB57pCYQobejLoNgqaA6trr3zxxrbm4UXe&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [18 / 51 ] parallel fetch: failed to fetch package: QmaoxFZcgwGyoB57pCYQobejLoNgqaA6trr3zxxrbm4UXe: Post https://ipfs.io/api/v0/get?arg=QmaoxFZcgwGyoB57pCYQobejLoNgqaA6trr3zxxrbm4UXe&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSpJByNKFX1sCsHBEp3R73FL4NF6FnQTEGyNAXHm2GS52&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [19 / 51 ] parallel fetch: failed to fetch package: QmSpJByNKFX1sCsHBEp3R73FL4NF6FnQTEGyNAXHm2GS52: Post https://ipfs.io/api/v0/get?arg=QmSpJByNKFX1sCsHBEp3R73FL4NF6FnQTEGyNAXHm2GS52&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXs1igHHEaUmMxKtbP8Z9wTjitQ75sqxaKQP4QgnLN4nn&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [20 / 51 ] parallel fetch: failed to fetch package: QmXs1igHHEaUmMxKtbP8Z9wTjitQ75sqxaKQP4QgnLN4nn: Post https://ipfs.io/api/v0/get?arg=QmXs1igHHEaUmMxKtbP8Z9wTjitQ75sqxaKQP4QgnLN4nn&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmaFNtBAXX4nVMQWbUqNysXyhevUj1k4B1y5uS45LC7Vw9&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [21 / 51 ] parallel fetch: failed to fetch package: QmaFNtBAXX4nVMQWbUqNysXyhevUj1k4B1y5uS45LC7Vw9: Post https://ipfs.io/api/v0/get?arg=QmaFNtBAXX4nVMQWbUqNysXyhevUj1k4B1y5uS45LC7Vw9&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPGxZ1DP2w45WcogpW1h43BvseXbfke9N91qotpoQcUeS&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [22 / 51 ] parallel fetch: failed to fetch package: QmPGxZ1DP2w45WcogpW1h43BvseXbfke9N91qotpoQcUeS: Post https://ipfs.io/api/v0/get?arg=QmPGxZ1DP2w45WcogpW1h43BvseXbfke9N91qotpoQcUeS&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSF8fPo3jgVBAy8fpdjjYqgG87dkJgUprRBHRd2tmfgpP&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [23 / 51 ] parallel fetch: failed to fetch package: QmSF8fPo3jgVBAy8fpdjjYqgG87dkJgUprRBHRd2tmfgpP: Post https://ipfs.io/api/v0/get?arg=QmSF8fPo3jgVBAy8fpdjjYqgG87dkJgUprRBHRd2tmfgpP&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZvZSVtvxak4dcTkhsQhqd1SQ6rg5UzaSTu62WfWKjj93&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [24 / 51 ] parallel fetch: failed to fetch package: QmZvZSVtvxak4dcTkhsQhqd1SQ6rg5UzaSTu62WfWKjj93: Post https://ipfs.io/api/v0/get?arg=QmZvZSVtvxak4dcTkhsQhqd1SQ6rg5UzaSTu62WfWKjj93&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUaGhKyLgTuYDdQsbKST1tYr2CVoix59rqaxdxqk2UbfK&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [25 / 51 ] parallel fetch: failed to fetch package: QmUaGhKyLgTuYDdQsbKST1tYr2CVoix59rqaxdxqk2UbfK: Post https://ipfs.io/api/v0/get?arg=QmUaGhKyLgTuYDdQsbKST1tYr2CVoix59rqaxdxqk2UbfK&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmYDscK7dmdo2GZ9aumS8s5auUUAH5mR1jvj5pYhWusfK7&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [26 / 51 ] parallel fetch: failed to fetch package: QmYDscK7dmdo2GZ9aumS8s5auUUAH5mR1jvj5pYhWusfK7: Post https://ipfs.io/api/v0/get?arg=QmYDscK7dmdo2GZ9aumS8s5auUUAH5mR1jvj5pYhWusfK7&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmNPv1yzXBqxzqjfTzHCeBoicxxZgHzLezdY2hMCZ3r6EU&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [27 / 51 ] parallel fetch: failed to fetch package: QmNPv1yzXBqxzqjfTzHCeBoicxxZgHzLezdY2hMCZ3r6EU: Post https://ipfs.io/api/v0/get?arg=QmNPv1yzXBqxzqjfTzHCeBoicxxZgHzLezdY2hMCZ3r6EU&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZRjKbHa6DenStpQJFiaPcEwkZqrx7TH6xTf342LDU3qM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [28 / 51 ] parallel fetch: failed to fetch package: QmZRjKbHa6DenStpQJFiaPcEwkZqrx7TH6xTf342LDU3qM: Post https://ipfs.io/api/v0/get?arg=QmZRjKbHa6DenStpQJFiaPcEwkZqrx7TH6xTf342LDU3qM&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmXuBJ7DR6k3rmUEKtvVMhwjmXDuJgXXPUt4LQXKBMsU93&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [29 / 51 ] parallel fetch: failed to fetch package: QmXuBJ7DR6k3rmUEKtvVMhwjmXDuJgXXPUt4LQXKBMsU93: Post https://ipfs.io/api/v0/get?arg=QmXuBJ7DR6k3rmUEKtvVMhwjmXDuJgXXPUt4LQXKBMsU93&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmSk46nSD78YiuNojYMS8NW6hSCjH95JajqqzzoychZgef&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [30 / 51 ] parallel fetch: failed to fetch package: QmSk46nSD78YiuNojYMS8NW6hSCjH95JajqqzzoychZgef: Post https://ipfs.io/api/v0/get?arg=QmSk46nSD78YiuNojYMS8NW6hSCjH95JajqqzzoychZgef&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPSBJL4momYnE7DcUyk2DVhD6rH488ZmHBGLbxNdhU44K&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [31 / 51 ] parallel fetch: failed to fetch package: QmPSBJL4momYnE7DcUyk2DVhD6rH488ZmHBGLbxNdhU44K: Post https://ipfs.io/api/v0/get?arg=QmPSBJL4momYnE7DcUyk2DVhD6rH488ZmHBGLbxNdhU44K&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmbZ6Cee2uHjG7hf19qLHppgKDRtaG4CVtMzdmK9VCVqLu&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [32 / 51 ] parallel fetch: failed to fetch package: QmbZ6Cee2uHjG7hf19qLHppgKDRtaG4CVtMzdmK9VCVqLu: Post https://ipfs.io/api/v0/get?arg=QmbZ6Cee2uHjG7hf19qLHppgKDRtaG4CVtMzdmK9VCVqLu&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWJwi61vii5g8zQUB9UGegfUbmhTKHgeDFP9XuSp5jZ4&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [33 / 51 ] parallel fetch: failed to fetch package: QmeWJwi61vii5g8zQUB9UGegfUbmhTKHgeDFP9XuSp5jZ4: Post https://ipfs.io/api/v0/get?arg=QmeWJwi61vii5g8zQUB9UGegfUbmhTKHgeDFP9XuSp5jZ4&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeWQMDa5dSdP4n8WDeoY5z8L2EKVqF4ZvK4VEHsLqXsGu&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [34 / 51 ] parallel fetch: failed to fetch package: QmeWQMDa5dSdP4n8WDeoY5z8L2EKVqF4ZvK4VEHsLqXsGu: Post https://ipfs.io/api/v0/get?arg=QmeWQMDa5dSdP4n8WDeoY5z8L2EKVqF4ZvK4VEHsLqXsGu&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmZ4Qi3GaRbjcx28Sme5eMH7RQjGkt8wHxt2a65oLaeFEV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [35 / 51 ] parallel fetch: failed to fetch package: QmZ4Qi3GaRbjcx28Sme5eMH7RQjGkt8wHxt2a65oLaeFEV: Post https://ipfs.io/api/v0/get?arg=QmZ4Qi3GaRbjcx28Sme5eMH7RQjGkt8wHxt2a65oLaeFEV&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPJUtEJsm5YLUWhF6imvyCH8KZXRJa9Wup7FDMwTy5Ufz&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [36 / 51 ] parallel fetch: failed to fetch package: QmPJUtEJsm5YLUWhF6imvyCH8KZXRJa9Wup7FDMwTy5Ufz: Post https://ipfs.io/api/v0/get?arg=QmPJUtEJsm5YLUWhF6imvyCH8KZXRJa9Wup7FDMwTy5Ufz&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmTGLHiFMABaPXGAJMA2tu3DXkaFLTxkQXKeowp2jMqvEk&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [37 / 51 ] parallel fetch: failed to fetch package: QmTGLHiFMABaPXGAJMA2tu3DXkaFLTxkQXKeowp2jMqvEk: Post https://ipfs.io/api/v0/get?arg=QmTGLHiFMABaPXGAJMA2tu3DXkaFLTxkQXKeowp2jMqvEk&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmTKsRYeY4simJyf37K93juSq75Lo8MVCDJ7owjmf46u8W&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [38 / 51 ] parallel fetch: failed to fetch package: QmTKsRYeY4simJyf37K93juSq75Lo8MVCDJ7owjmf46u8W: Post https://ipfs.io/api/v0/get?arg=QmTKsRYeY4simJyf37K93juSq75Lo8MVCDJ7owjmf46u8W&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmWUswjn261LSyVxWAEpMVtPdy8zmKBJJfBpG3Qdpa8ZsE&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [39 / 51 ] parallel fetch: failed to fetch package: QmWUswjn261LSyVxWAEpMVtPdy8zmKBJJfBpG3Qdpa8ZsE: Post https://ipfs.io/api/v0/get?arg=QmWUswjn261LSyVxWAEpMVtPdy8zmKBJJfBpG3Qdpa8ZsE&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmVYxfoJQiZijTgPNHCHgHELvQpbsJNTg6Crmc3dQkj3yy&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [40 / 51 ] parallel fetch: failed to fetch package: QmVYxfoJQiZijTgPNHCHgHELvQpbsJNTg6Crmc3dQkj3yy: Post https://ipfs.io/api/v0/get?arg=QmVYxfoJQiZijTgPNHCHgHELvQpbsJNTg6Crmc3dQkj3yy&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=Qme1g4e3m2SmdiSGGU3vSWmUStwUjc5oECnEriaK9Xa1HU&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [41 / 51 ] parallel fetch: failed to fetch package: Qme1g4e3m2SmdiSGGU3vSWmUStwUjc5oECnEriaK9Xa1HU: Post https://ipfs.io/api/v0/get?arg=Qme1g4e3m2SmdiSGGU3vSWmUStwUjc5oECnEriaK9Xa1HU&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmfJHywXQu98UeZtGJBQrPAR6AtmDjjbe3qjTo9piXHPnx&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [42 / 51 ] parallel fetch: failed to fetch package: QmfJHywXQu98UeZtGJBQrPAR6AtmDjjbe3qjTo9piXHPnx: Post https://ipfs.io/api/v0/get?arg=QmfJHywXQu98UeZtGJBQrPAR6AtmDjjbe3qjTo9piXHPnx&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmeiMCBkYHxkDkDfnDadzz4YxY5ruL5Pj499essE4vRsGM&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [43 / 51 ] parallel fetch: failed to fetch package: QmeiMCBkYHxkDkDfnDadzz4YxY5ruL5Pj499essE4vRsGM: Post https://ipfs.io/api/v0/get?arg=QmeiMCBkYHxkDkDfnDadzz4YxY5ruL5Pj499essE4vRsGM&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRWDav6mzWseLWeYfVd5fvUKiVe9xNH29YfMF438fG364&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [44 / 51 ] parallel fetch: failed to fetch package: QmRWDav6mzWseLWeYfVd5fvUKiVe9xNH29YfMF438fG364: Post https://ipfs.io/api/v0/get?arg=QmRWDav6mzWseLWeYfVd5fvUKiVe9xNH29YfMF438fG364&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmV3NSS3A1kX5s28r7yLczhDsXzkgo65cqRgKFXYunWZmD&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [45 / 51 ] parallel fetch: failed to fetch package: QmV3NSS3A1kX5s28r7yLczhDsXzkgo65cqRgKFXYunWZmD: Post https://ipfs.io/api/v0/get?arg=QmV3NSS3A1kX5s28r7yLczhDsXzkgo65cqRgKFXYunWZmD&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmRPFbahurzFXhEcDJHjkAT3TiN8XktDZhgrteHSeAWiuz&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [46 / 51 ] parallel fetch: failed to fetch package: QmRPFbahurzFXhEcDJHjkAT3TiN8XktDZhgrteHSeAWiuz: Post https://ipfs.io/api/v0/get?arg=QmRPFbahurzFXhEcDJHjkAT3TiN8XktDZhgrteHSeAWiuz&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmWi28zbQG6B1xfaaWx5cYoLn3kBFU6pQ6GWQNRV5P6dNe&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [47 / 51 ] parallel fetch: failed to fetch package: QmWi28zbQG6B1xfaaWx5cYoLn3kBFU6pQ6GWQNRV5P6dNe: Post https://ipfs.io/api/v0/get?arg=QmWi28zbQG6B1xfaaWx5cYoLn3kBFU6pQ6GWQNRV5P6dNe&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmPG2kW5t27LuHgHnvhUwbHCNHAt2eUcb4gPHqofrESUdB&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [48 / 51 ] parallel fetch: failed to fetch package: QmPG2kW5t27LuHgHnvhUwbHCNHAt2eUcb4gPHqofrESUdB: Post https://ipfs.io/api/v0/get?arg=QmPG2kW5t27LuHgHnvhUwbHCNHAt2eUcb4gPHqofrESUdB&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmcyaFHbyiZfoX5GTpcqqCPYmbjYNAhRDekXSJPFHdYNSV&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [49 / 51 ] parallel fetch: failed to fetch package: QmcyaFHbyiZfoX5GTpcqqCPYmbjYNAhRDekXSJPFHdYNSV: Post https://ipfs.io/api/v0/get?arg=QmcyaFHbyiZfoX5GTpcqqCPYmbjYNAhRDekXSJPFHdYNSV&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmUA1aACeXdawsoHqutU4ozwrYGduFSQEz6n1hqXuE9i8k&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [50 / 51 ] parallel fetch: failed to fetch package: QmUA1aACeXdawsoHqutU4ozwrYGduFSQEz6n1hqXuE9i8k: Post https://ipfs.io/api/v0/get?arg=QmUA1aACeXdawsoHqutU4ozwrYGduFSQEz6n1hqXuE9i8k&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: from shell.Get(): &url.Error{Op:"Post", URL:"https://ipfs.io/api/v0/get?arg=QmU1N5xVAUXgo3XRTt6GhJ2SuJEbxj2zRgMS7FpjSR2U83&encoding=json&stream-channels=true", Err:x509.SystemRootsError{Err:error(nil)}}
ERROR: [51 / 51 ] parallel fetch: failed to fetch package: QmU1N5xVAUXgo3XRTt6GhJ2SuJEbxj2zRgMS7FpjSR2U83: Post https://ipfs.io/api/v0/get?arg=QmU1N5xVAUXgo3XRTt6GhJ2SuJEbxj2zRgMS7FpjSR2U83&encoding=json&stream-channels=true: x509: failed to load system roots and no roots provided
ERROR: install deps:%!(EXTRA *errors.errorString=failed to fetch dependencies) 
builder for ‘/nix/store/5ddk7j9rn3fn5p9n4x0lk0lahssq88rh-ipfs-0.4.8-gxdeps.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/jpixpv15al0sldwpx58gqphjncxib4jv-ipfs-0.4.8.drv’: 1 dependencies couldn't be built
[...]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24704

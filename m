From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2.7-urllib3 fails to build against libreSSL
Date: Fri, 10 Feb 2017 06:52:36 +0000
Message-ID: <22616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22616
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using:
```
packageOverrides = pkgs: rec {
    openssl = pkgs.libressl_2_4;
    ...
};
```
`urllib3` (as pulled in by nixops in this case) fails to build. Log is below. It sounds like it relies on SSLv3, which is no longer in LibreSSL.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.03.git.01ca916 (Gorilla)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.6`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.03.git.01ca916411"`

## Log
```
# nixos-rebuild build
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/w1fxm91mry66hfb1cs7pynhjdadrijid-python2.7-urllib3-1.12.drv
  /nix/store/076qva9avm6zxnsq7j1f7rzkpy1p1hgh-python2.7-httpretty-0.8.10.drv
  /nix/store/75cxy0qh3ipnr4nd3i4r0rsygckiynf0-python2.7-boto3-1.4.2.drv
  /nix/store/vz4ir2lj4nmjyj3xv6h87kczmw5bbfq4-python2.7-boto-2.45.0.drv
  /nix/store/nq8d2bw0hligxxvsr0cf9f6jj7spf8fa-nixops-1.4.drv
  /nix/store/9kggzf1bp49qg6m25xjjcs3wk9v5sdcz-system-path.drv
  /nix/store/ikv8y29cxl14jy0xgcyypmvva1h4asz0-dbus-conf.drv
  /nix/store/7vjq21ld08p7a4b60f97zsfb01q755qz-unit-dbus.service.drv
  /nix/store/927wbis1qjzf3lskmdhqgx3w7n2962ph-user-units.drv
  /nix/store/giha3m2ldjn63icx7i1zqapmr6b590l2-unit-polkit.service.drv
  /nix/store/wlxglzvrcq7m52kri0ca5mqybkv0hrr9-system-units.drv
  /nix/store/8yhw90g1j4hp8srdqw4fpz4931dzv5lc-etc.drv
  /nix/store/rpbax2bjk7bzdk7vq3cvmr8nq7kl4ra2-nixos-system-braid-17.03.git.176a967.drv
building path(s) ‘/nix/store/lw3922k9mafrxb08l61mi6md8if8l64n-python2.7-boto3-1.4.2’
building path(s) ‘/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12’
unpacking sources
unpacking source archive /nix/store/v5k4f15hjx9yh30qfpxdkz3qy0x6pq0l-boto3-1.4.2-src
unpacking sources
unpacking source archive /nix/store/l4fajjsbb6hvmhqmf3zsbwaz9g1bn0z4-urllib3-1.12.tar.gz
source root is urllib3-1.12
setting SOURCE_DATE_EPOCH to timestamp 1441564846 of file urllib3-1.12/urllib3.egg-info/top_level.txt
source root is boto3-1.4.2-src
patching sources
configuring
building
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file boto3-1.4.2-src/tox.ini
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/urllib3
copying urllib3/response.py -> build/lib/urllib3
copying urllib3/request.py -> build/lib/urllib3
copying urllib3/poolmanager.py -> build/lib/urllib3
copying urllib3/filepost.py -> build/lib/urllib3
copying urllib3/fields.py -> build/lib/urllib3
copying urllib3/exceptions.py -> build/lib/urllib3
copying urllib3/connectionpool.py -> build/lib/urllib3
copying urllib3/connection.py -> build/lib/urllib3
copying urllib3/_collections.py -> build/lib/urllib3
copying urllib3/__init__.py -> build/lib/urllib3
creating build/lib/urllib3/packages
copying urllib3/packages/six.py -> build/lib/urllib3/packages
copying urllib3/packages/ordered_dict.py -> build/lib/urllib3/packages
copying urllib3/packages/__init__.py -> build/lib/urllib3/packages
creating build/lib/urllib3/packages/ssl_match_hostname
copying urllib3/packages/ssl_match_hostname/_implementation.py -> build/lib/urllib3/packages/ssl_match_hostname
copying urllib3/packages/ssl_match_hostname/__init__.py -> build/lib/urllib3/packages/ssl_match_hostname
creating build/lib/urllib3/contrib
copying urllib3/contrib/pyopenssl.py -> build/lib/urllib3/contrib
copying urllib3/contrib/ntlmpool.py -> build/lib/urllib3/contrib
copying urllib3/contrib/appengine.py -> build/lib/urllib3/contrib
copying urllib3/contrib/__init__.py -> build/lib/urllib3/contrib
creating build/lib/urllib3/util
copying urllib3/util/url.py -> build/lib/urllib3/util
copying urllib3/util/timeout.py -> build/lib/urllib3/util
copying urllib3/util/ssl_.py -> build/lib/urllib3/util
copying urllib3/util/retry.py -> build/lib/urllib3/util
copying urllib3/util/response.py -> build/lib/urllib3/util
copying urllib3/util/request.py -> build/lib/urllib3/util
copying urllib3/util/connection.py -> build/lib/urllib3/util
copying urllib3/util/__init__.py -> build/lib/urllib3/util
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/urllib3
creating build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/__init__.py -> build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/connection.py -> build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/request.py -> build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/response.py -> build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/retry.py -> build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/ssl_.py -> build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/timeout.py -> build/bdist.linux-x86_64/wheel/urllib3/util
copying build/lib/urllib3/util/url.py -> build/bdist.linux-x86_64/wheel/urllib3/util
creating build/bdist.linux-x86_64/wheel/urllib3/contrib
copying build/lib/urllib3/contrib/__init__.py -> build/bdist.linux-x86_64/wheel/urllib3/contrib
copying build/lib/urllib3/contrib/appengine.py -> build/bdist.linux-x86_64/wheel/urllib3/contrib
copying build/lib/urllib3/contrib/ntlmpool.py -> build/bdist.linux-x86_64/wheel/urllib3/contrib
copying build/lib/urllib3/contrib/pyopenssl.py -> build/bdist.linux-x86_64/wheel/urllib3/contrib
creating build/bdist.linux-x86_64/wheel/urllib3/packages
creating build/bdist.linux-x86_64/wheel/urllib3/packages/ssl_match_hostname
copying build/lib/urllib3/packages/ssl_match_hostname/__init__.py -> build/bdist.linux-x86_64/wheel/urllib3/packages/ssl_match_hostname
copying build/lib/urllib3/packages/ssl_match_hostname/_implementation.py -> build/bdist.linux-x86_64/wheel/urllib3/packages/ssl_match_hostname
copying build/lib/urllib3/packages/__init__.py -> build/bdist.linux-x86_64/wheel/urllib3/packages
copying build/lib/urllib3/packages/ordered_dict.py -> build/bdist.linux-x86_64/wheel/urllib3/packages
copying build/lib/urllib3/packages/six.py -> build/bdist.linux-x86_64/wheel/urllib3/packages
copying build/lib/urllib3/__init__.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/_collections.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/connection.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/connectionpool.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/exceptions.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/fields.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/filepost.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/poolmanager.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/request.py -> build/bdist.linux-x86_64/wheel/urllib3
copying build/lib/urllib3/response.py -> build/bdist.linux-x86_64/wheel/urllib3
running install_egg_info
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/boto3
copying boto3/utils.py -> build/lib/boto3
copying boto3/session.py -> build/lib/boto3
copying boto3/exceptions.py -> build/lib/boto3
copying boto3/compat.py -> build/lib/boto3
copying boto3/__init__.py -> build/lib/boto3
creating build/lib/boto3/s3
copying boto3/s3/transfer.py -> build/lib/boto3/s3
copying boto3/s3/inject.py -> build/lib/boto3/s3
copying boto3/s3/__init__.py -> build/lib/boto3/s3
creating build/lib/boto3/resources
copying boto3/resources/response.py -> build/lib/boto3/resources
running egg_info
copying boto3/resources/params.py -> build/lib/boto3/resources
copying boto3/resources/model.py -> build/lib/boto3/resources
copying boto3/resources/factory.py -> build/lib/boto3/resources
copying boto3/resources/collection.py -> build/lib/boto3/resources
copying boto3/resources/base.py -> build/lib/boto3/resources
copying boto3/resources/action.py -> build/lib/boto3/resources
copying boto3/resources/__init__.py -> build/lib/boto3/resources
creating build/lib/boto3/ec2
copying boto3/ec2/deletetags.py -> build/lib/boto3/ec2
copying boto3/ec2/createtags.py -> build/lib/boto3/ec2
copying boto3/ec2/__init__.py -> build/lib/boto3/ec2
writing requirements to urllib3.egg-info/requires.txt
writing urllib3.egg-info/PKG-INFO
creating build/lib/boto3/dynamodb
copying boto3/dynamodb/types.py -> build/lib/boto3/dynamodb
writing top-level names to urllib3.egg-info/top_level.txt
writing dependency_links to urllib3.egg-info/dependency_links.txt
copying boto3/dynamodb/transform.py -> build/lib/boto3/dynamodb
copying boto3/dynamodb/table.py -> build/lib/boto3/dynamodb
copying boto3/dynamodb/conditions.py -> build/lib/boto3/dynamodb
copying boto3/dynamodb/__init__.py -> build/lib/boto3/dynamodb
creating build/lib/boto3/docs
copying boto3/docs/waiter.py -> build/lib/boto3/docs
copying boto3/docs/utils.py -> build/lib/boto3/docs
copying boto3/docs/subresource.py -> build/lib/boto3/docs
copying boto3/docs/service.py -> build/lib/boto3/docs
reading manifest file 'urllib3.egg-info/SOURCES.txt'
copying boto3/docs/resource.py -> build/lib/boto3/docs
copying boto3/docs/method.py -> build/lib/boto3/docs
copying boto3/docs/docstring.py -> build/lib/boto3/docs
copying boto3/docs/collection.py -> build/lib/boto3/docs
copying boto3/docs/client.py -> build/lib/boto3/docs
copying boto3/docs/base.py -> build/lib/boto3/docs
copying boto3/docs/attr.py -> build/lib/boto3/docs
copying boto3/docs/action.py -> build/lib/boto3/docs
reading manifest template 'MANIFEST.in'
copying boto3/docs/__init__.py -> build/lib/boto3/docs
running egg_info
warning: no previously-included files matching '*' found under directory 'docs/_build'
writing manifest file 'urllib3.egg-info/SOURCES.txt'
Copying urllib3.egg-info to build/bdist.linux-x86_64/wheel/urllib3-1.12-py2.7.egg-info
running install_scripts
creating boto3.egg-info
writing requirements to boto3.egg-info/requires.txt
writing boto3.egg-info/PKG-INFO
writing top-level names to boto3.egg-info/top_level.txt
writing dependency_links to boto3.egg-info/dependency_links.txt
writing manifest file 'boto3.egg-info/SOURCES.txt'
reading manifest file 'boto3.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'boto3.egg-info/SOURCES.txt'
creating build/lib/boto3/data
creating build/lib/boto3/data/cloudformation
creating build/lib/boto3/data/cloudformation/2010-05-15
copying boto3/data/cloudformation/2010-05-15/resources-1.json -> build/lib/boto3/data/cloudformation/2010-05-15
creating build/lib/boto3/data/cloudwatch
creating build/lib/boto3/data/cloudwatch/2010-08-01
copying boto3/data/cloudwatch/2010-08-01/resources-1.json -> build/lib/boto3/data/cloudwatch/2010-08-01
creating build/lib/boto3/data/dynamodb
creating build/lib/boto3/data/dynamodb/2012-08-10
copying boto3/data/dynamodb/2012-08-10/resources-1.json -> build/lib/boto3/data/dynamodb/2012-08-10
creating build/lib/boto3/data/ec2
creating build/lib/boto3/data/ec2/2014-10-01
copying boto3/data/ec2/2014-10-01/resources-1.json -> build/lib/boto3/data/ec2/2014-10-01
creating build/lib/boto3/data/ec2/2015-03-01
copying boto3/data/ec2/2015-03-01/resources-1.json -> build/lib/boto3/data/ec2/2015-03-01
creating build/lib/boto3/data/ec2/2015-04-15
copying boto3/data/ec2/2015-04-15/resources-1.json -> build/lib/boto3/data/ec2/2015-04-15
creating build/lib/boto3/data/ec2/2015-10-01
copying boto3/data/ec2/2015-10-01/resources-1.json -> build/lib/boto3/data/ec2/2015-10-01
creating build/lib/boto3/data/ec2/2016-04-01
copying boto3/data/ec2/2016-04-01/resources-1.json -> build/lib/boto3/data/ec2/2016-04-01
creating build/lib/boto3/data/ec2/2016-09-15
copying boto3/data/ec2/2016-09-15/resources-1.json -> build/lib/boto3/data/ec2/2016-09-15
creating build/lib/boto3/data/ec2/2016-11-15
copying boto3/data/ec2/2016-11-15/resources-1.json -> build/lib/boto3/data/ec2/2016-11-15
creating build/lib/boto3/data/glacier
creating build/lib/boto3/data/glacier/2012-06-01
copying boto3/data/glacier/2012-06-01/resources-1.json -> build/lib/boto3/data/glacier/2012-06-01
creating build/lib/boto3/data/iam
creating build/lib/boto3/data/iam/2010-05-08
copying boto3/data/iam/2010-05-08/resources-1.json -> build/lib/boto3/data/iam/2010-05-08
creating build/lib/boto3/data/opsworks
creating build/lib/boto3/data/opsworks/2013-02-18
copying boto3/data/opsworks/2013-02-18/resources-1.json -> build/lib/boto3/data/opsworks/2013-02-18
creating build/lib/boto3/data/s3
creating build/lib/boto3/data/s3/2006-03-01
copying boto3/data/s3/2006-03-01/resources-1.json -> build/lib/boto3/data/s3/2006-03-01
creating build/lib/boto3/data/sns
creating build/lib/boto3/data/sns/2010-03-31
copying boto3/data/sns/2010-03-31/resources-1.json -> build/lib/boto3/data/sns/2010-03-31
creating build/lib/boto3/data/sqs
creating build/lib/boto3/data/sqs/2012-11-05
copying boto3/data/sqs/2012-11-05/resources-1.json -> build/lib/boto3/data/sqs/2012-11-05
creating build/lib/boto3/examples
copying boto3/examples/s3.rst -> build/lib/boto3/examples
copying boto3/examples/cloudfront.rst -> build/lib/boto3/examples
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/boto3
creating build/bdist.linux-x86_64/wheel/boto3/examples
copying build/lib/boto3/examples/cloudfront.rst -> build/bdist.linux-x86_64/wheel/boto3/examples
copying build/lib/boto3/examples/s3.rst -> build/bdist.linux-x86_64/wheel/boto3/examples
creating build/bdist.linux-x86_64/wheel/boto3/data
creating build/bdist.linux-x86_64/wheel/boto3/data/sqs
creating build/bdist.linux-x86_64/wheel/boto3/data/sqs/2012-11-05
copying build/lib/boto3/data/sqs/2012-11-05/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/sqs/2012-11-05
creating build/bdist.linux-x86_64/wheel/boto3/data/sns
creating build/bdist.linux-x86_64/wheel/boto3/data/sns/2010-03-31
copying build/lib/boto3/data/sns/2010-03-31/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/sns/2010-03-31
creating build/bdist.linux-x86_64/wheel/boto3/data/s3
creating build/bdist.linux-x86_64/wheel/boto3/data/s3/2006-03-01
copying build/lib/boto3/data/s3/2006-03-01/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/s3/2006-03-01
creating build/bdist.linux-x86_64/wheel/boto3/data/opsworks
creating build/bdist.linux-x86_64/wheel/boto3/data/opsworks/2013-02-18
copying build/lib/boto3/data/opsworks/2013-02-18/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/opsworks/2013-02-18
creating build/bdist.linux-x86_64/wheel/boto3/data/iam
creating build/bdist.linux-x86_64/wheel/boto3/data/iam/2010-05-08
copying build/lib/boto3/data/iam/2010-05-08/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/iam/2010-05-08
creating build/bdist.linux-x86_64/wheel/boto3/data/glacier
creating build/bdist.linux-x86_64/wheel/boto3/data/glacier/2012-06-01
copying build/lib/boto3/data/glacier/2012-06-01/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/glacier/2012-06-01
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2/2016-11-15
copying build/lib/boto3/data/ec2/2016-11-15/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/ec2/2016-11-15
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2/2016-09-15
copying build/lib/boto3/data/ec2/2016-09-15/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/ec2/2016-09-15
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2/2016-04-01
copying build/lib/boto3/data/ec2/2016-04-01/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/ec2/2016-04-01
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2/2015-10-01
copying build/lib/boto3/data/ec2/2015-10-01/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/ec2/2015-10-01
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2/2015-04-15
copying build/lib/boto3/data/ec2/2015-04-15/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/ec2/2015-04-15
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2/2015-03-01
copying build/lib/boto3/data/ec2/2015-03-01/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/ec2/2015-03-01
creating build/bdist.linux-x86_64/wheel/boto3/data/ec2/2014-10-01
copying build/lib/boto3/data/ec2/2014-10-01/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/ec2/2014-10-01
creating build/bdist.linux-x86_64/wheel/boto3/data/dynamodb
creating build/bdist.linux-x86_64/wheel/boto3/data/dynamodb/2012-08-10
copying build/lib/boto3/data/dynamodb/2012-08-10/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/dynamodb/2012-08-10
creating build/bdist.linux-x86_64/wheel/boto3/data/cloudwatch
creating build/bdist.linux-x86_64/wheel/boto3/data/cloudwatch/2010-08-01
copying build/lib/boto3/data/cloudwatch/2010-08-01/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/cloudwatch/2010-08-01
creating build/bdist.linux-x86_64/wheel/boto3/data/cloudformation
creating build/bdist.linux-x86_64/wheel/boto3/data/cloudformation/2010-05-15
copying build/lib/boto3/data/cloudformation/2010-05-15/resources-1.json -> build/bdist.linux-x86_64/wheel/boto3/data/cloudformation/2010-05-15
creating build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/__init__.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/action.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/attr.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/base.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/client.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/collection.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/docstring.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/method.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/resource.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/service.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/subresource.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/utils.py -> build/bdist.linux-x86_64/wheel/boto3/docs
copying build/lib/boto3/docs/waiter.py -> build/bdist.linux-x86_64/wheel/boto3/docs
creating build/bdist.linux-x86_64/wheel/boto3/dynamodb
copying build/lib/boto3/dynamodb/__init__.py -> build/bdist.linux-x86_64/wheel/boto3/dynamodb
copying build/lib/boto3/dynamodb/conditions.py -> build/bdist.linux-x86_64/wheel/boto3/dynamodb
copying build/lib/boto3/dynamodb/table.py -> build/bdist.linux-x86_64/wheel/boto3/dynamodb
copying build/lib/boto3/dynamodb/transform.py -> build/bdist.linux-x86_64/wheel/boto3/dynamodb
copying build/lib/boto3/dynamodb/types.py -> build/bdist.linux-x86_64/wheel/boto3/dynamodb
creating build/bdist.linux-x86_64/wheel/boto3/ec2
copying build/lib/boto3/ec2/__init__.py -> build/bdist.linux-x86_64/wheel/boto3/ec2
copying build/lib/boto3/ec2/createtags.py -> build/bdist.linux-x86_64/wheel/boto3/ec2
copying build/lib/boto3/ec2/deletetags.py -> build/bdist.linux-x86_64/wheel/boto3/ec2
creating build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/__init__.py -> build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/action.py -> build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/base.py -> build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/collection.py -> build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/factory.py -> build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/model.py -> build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/params.py -> build/bdist.linux-x86_64/wheel/boto3/resources
copying build/lib/boto3/resources/response.py -> build/bdist.linux-x86_64/wheel/boto3/resources
creating build/bdist.linux-x86_64/wheel/boto3/s3
copying build/lib/boto3/s3/__init__.py -> build/bdist.linux-x86_64/wheel/boto3/s3
copying build/lib/boto3/s3/inject.py -> build/bdist.linux-x86_64/wheel/boto3/s3
copying build/lib/boto3/s3/transfer.py -> build/bdist.linux-x86_64/wheel/boto3/s3
copying build/lib/boto3/__init__.py -> build/bdist.linux-x86_64/wheel/boto3
copying build/lib/boto3/compat.py -> build/bdist.linux-x86_64/wheel/boto3
copying build/lib/boto3/exceptions.py -> build/bdist.linux-x86_64/wheel/boto3
copying build/lib/boto3/session.py -> build/bdist.linux-x86_64/wheel/boto3
copying build/lib/boto3/utils.py -> build/bdist.linux-x86_64/wheel/boto3
running install_egg_info
creating build/bdist.linux-x86_64/wheel/urllib3-1.12.dist-info/WHEEL
Copying boto3.egg-info to build/bdist.linux-x86_64/wheel/boto3-1.4.2-py2.7.egg-info
running install_scripts
installing
/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/dist /tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12
/nix/store/rcadqln9b2cr9sc67qmaahm25bl5gx49-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/wheel/bdist_wheel.py:333: UserWarning: setup.cfg requirements overwrite values from setup.py
  warnings.warn('setup.cfg requirements overwrite values from setup.py')
creating build/bdist.linux-x86_64/wheel/boto3-1.4.2.dist-info/WHEEL
installing
/tmp/nix-build-python2.7-boto3-1.4.2.drv-0/boto3-1.4.2-src/dist /tmp/nix-build-python2.7-boto3-1.4.2.drv-0/boto3-1.4.2-src
Processing ./urllib3-1.12-py2.py3-none-any.whl
Installing collected packages: urllib3
Processing ./boto3-1.4.2-py2.py3-none-any.whl
Successfully installed urllib3-1.12
/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12
post-installation fixup
Requirement already satisfied: jmespath<1.0.0,>=0.7.1 in /nix/store/hxsnk5kl9ndfyphdvlsza4firrsd4r3r-python2.7-jmespath-0.9.0/lib/python2.7/site-packages (from boto3==1.4.2)
shrinking RPATHs of ELF executables and libraries in /nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12
Requirement already satisfied: s3transfer<0.2.0,>=0.1.0 in /nix/store/hmig9w51vgn6w9gp8jljbaz624vdcgf8-python2.7-s3transfer-0.1.9/lib/python2.7/site-packages (from boto3==1.4.2)
Collecting botocore<1.5.0,>=1.4.1 (from boto3==1.4.2)
  Could not find a version that satisfies the requirement botocore<1.5.0,>=1.4.1 (from boto3==1.4.2) (from versions: )
No matching distribution found for botocore<1.5.0,>=1.4.1 (from boto3==1.4.2)
stripping (with flags -S) in /nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib 
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/RECORD: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/INSTALLER: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/DESCRIPTION.rst: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/top_level.txt: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/METADATA: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/WHEEL: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/metadata.json: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3-1.12.dist-info/pbr.json: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/fields.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/response.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/poolmanager.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/filepost.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/_collections.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/filepost.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/connection.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/fields.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/exceptions.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/__init__.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/__init__.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/ssl_match_hostname/_implementation.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/ssl_match_hostname/__init__.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/ssl_match_hostname/__init__.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/ssl_match_hostname/_implementation.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/__init__.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/__init__.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/ordered_dict.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/six.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/ordered_dict.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/packages/six.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/connectionpool.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/retry.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/response.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/connection.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/ssl_.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/url.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/__init__.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/__init__.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/timeout.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/timeout.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/response.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/request.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/connection.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/request.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/url.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/ssl_.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/util/retry.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/response.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/request.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/connection.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/request.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/_collections.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/contrib/appengine.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/contrib/appengine.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/contrib/pyopenssl.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/contrib/pyopenssl.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/contrib/__init__.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/contrib/ntlmpool.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/contrib/ntlmpool.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/connectionpool.pyc: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/poolmanager.py: File format not recognized
strip:/nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12/lib/python2.7/site-packages/urllib3/exceptions.pyc: File format not recognized
patching script interpreter paths in /nix/store/f0j36a9yqj9hx57ik8yzxky0w6pc27hy-python2.7-urllib3-1.12
builder for ‘/nix/store/75cxy0qh3ipnr4nd3i4r0rsygckiynf0-python2.7-boto3-1.4.2.drv’ failed with exit code 1
running install tests
SKIP: NoseGAE plugin not used.
SKIP: NoseGAE plugin not used.
Failure: SkipTest (App Engine SDK not available.) ... SKIP: App Engine SDK not available.
Failure: SkipTest (Could not import PyOpenSSL: ImportError('No module named ndg.httpsclient.ssl_peer_verification',)) ... SKIP: Could not import PyOpenSSL: ImportError('No module named ndg.httpsclient.ssl_peer_verification',)
test_assert_fingerprint_md5 (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_assert_fingerprint_sha1 (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_assert_fingerprint_sha256 (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_assert_hostname_false (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_assert_invalid_fingerprint (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_assert_specific_hostname (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_ca_dir_verified (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_enhanced_ssl_connection (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_enhanced_timeout (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_good_fingerprint_and_hostname_mismatch (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_https_timeout (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_invalid_common_name (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_no_ssl (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_set_ssl_version_to_tlsv1 (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_simple (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_ssl_correct_system_time (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_ssl_unverified_with_ca_certs (test.with_dummyserver.test_https.TestHTTPS) ... ok
We should rely on the platform CA file to validate authenticity of SSL ... SKIP: Test requires PyOpenSSL
test_ssl_wrong_system_time (test.with_dummyserver.test_https.TestHTTPS) ... ok
test the _tunnel behavior ... ok
HTTPSConnection can still make connections if _tunnel_host isn't set ... SKIP: test_tunnel_old_python only runs on Python2.6.x or older
Test that bare HTTPSConnection can connect, make requests ... ok
test_verified (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_verified_with_bad_ca_certs (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_verified_without_ca_certs (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_verify_none_and_bad_fingerprint (test.with_dummyserver.test_https.TestHTTPS) ... ok
test_verify_none_and_good_fingerprint (test.with_dummyserver.test_https.TestHTTPS) ... ok
Ensure that a warning is raised when the cert from the server has ... ok
test_discards_connection_on_sslerror (test.with_dummyserver.test_https.TestHTTPS_TLSv1) ... ok
test_set_cert_default_cert_required (test.with_dummyserver.test_https.TestHTTPS_TLSv1) ... ok
test_set_ssl_version_to_sslv3 (test.with_dummyserver.test_https.TestHTTPS_TLSv1) ... ERROR
test_ssl_version_as_short_string (test.with_dummyserver.test_https.TestHTTPS_TLSv1) ... ERROR
test_ssl_version_as_string (test.with_dummyserver.test_https.TestHTTPS_TLSv1) ... ERROR
test_simple (test.with_dummyserver.test_no_ssl.TestHTTPSWithoutSSL) ... ok
test_simple (test.with_dummyserver.test_no_ssl.TestHTTPWithoutSSL) ... INFO:urllib3.connectionpool:Starting new HTTP connection (1): localhost
INFO:tornado.access:200 GET / (127.0.0.1) 0.32ms
DEBUG:urllib3.connectionpool:"GET / HTTP/1.1" 200 13
ok
test_add_comma_separated_multiheader (test.test_collections.TestHTTPHeaderDict) ... ok
test_add_well_known_multiheader (test.test_collections.TestHTTPHeaderDict) ... ok
test_copy (test.test_collections.TestHTTPHeaderDict) ... ok
test_create_from_dict (test.test_collections.TestHTTPHeaderDict) ... ok
test_create_from_headerdict (test.test_collections.TestHTTPHeaderDict) ... ok
test_create_from_iterator (test.test_collections.TestHTTPHeaderDict) ... ok
test_create_from_kwargs (test.test_collections.TestHTTPHeaderDict) ... ok
test_create_from_list (test.test_collections.TestHTTPHeaderDict) ... ok
test_delitem (test.test_collections.TestHTTPHeaderDict) ... ok
test_dict_conversion (test.test_collections.TestHTTPHeaderDict) ... ok
test_discard (test.test_collections.TestHTTPHeaderDict) ... ok
test_equal (test.test_collections.TestHTTPHeaderDict) ... ok
test_extend_from_container (test.test_collections.TestHTTPHeaderDict) ... ok
test_extend_from_dict (test.test_collections.TestHTTPHeaderDict) ... ok
test_extend_from_headerdict (test.test_collections.TestHTTPHeaderDict) ... ok
test_extend_from_list (test.test_collections.TestHTTPHeaderDict) ... ok
test_from_httplib_py2 (test.test_collections.TestHTTPHeaderDict) ... ok
test_getlist (test.test_collections.TestHTTPHeaderDict) ... ok
test_getlist_after_copy (test.test_collections.TestHTTPHeaderDict) ... ok
test_items (test.test_collections.TestHTTPHeaderDict) ... ok
test_len (test.test_collections.TestHTTPHeaderDict) ... ok
test_not_equal (test.test_collections.TestHTTPHeaderDict) ... ok
test_pop (test.test_collections.TestHTTPHeaderDict) ... ok
test_repr (test.test_collections.TestHTTPHeaderDict) ... ok
test_setitem (test.test_collections.TestHTTPHeaderDict) ... ok
test_string_enforcement (test.test_collections.TestHTTPHeaderDict) ... ok
test_update (test.test_collections.TestHTTPHeaderDict) ... ok
test_access_ordering (test.test_collections.TestLRUContainer) ... ok
test_delete (test.test_collections.TestLRUContainer) ... ok
test_disposal (test.test_collections.TestLRUContainer) ... ok
test_expire (test.test_collections.TestLRUContainer) ... ok
test_get (test.test_collections.TestLRUContainer) ... ok
test_iter (test.test_collections.TestLRUContainer) ... ok
test_maxsize (test.test_collections.TestLRUContainer) ... ok
test_same_key (test.test_collections.TestLRUContainer) ... ok
test_connection_source_address (test.test_compatibility.TestVersionCompatibility) ... ok
test_connection_strict (test.test_compatibility.TestVersionCompatibility) ... ok
test_absolute_url (test.test_connectionpool.TestConnectionPool) ... ok
test_assert_same_host (test.test_connectionpool.TestConnectionPool) ... ok
test_ca_certs_default_cert_required (test.test_connectionpool.TestConnectionPool) ... ok
test_contextmanager (test.test_connectionpool.TestConnectionPool) ... ok
test_exception_str (test.test_connectionpool.TestConnectionPool) ... ok
test_max_connections (test.test_connectionpool.TestConnectionPool) ... ok
test_no_host (test.test_connectionpool.TestConnectionPool) ... ok
test_pool_close (test.test_connectionpool.TestConnectionPool) ... ok
test_pool_edgecases (test.test_connectionpool.TestConnectionPool) ... ok
test_pool_size (test.test_connectionpool.TestConnectionPool) ... ok
test_pool_timeouts (test.test_connectionpool.TestConnectionPool) ... ok
test_retry_exception_str (test.test_connectionpool.TestConnectionPool) ... ok
test_same_host (test.test_connectionpool.TestConnectionPool) ... ok
test_header_parsing_errors (test.test_exceptions.TestFormat) ... ok
test_exceptions (test.test_exceptions.TestPickle) ... ok
test_exceptions_with_objects (test.test_exceptions.TestPickle) ... ok
test_create (test.test_fields.TestRequestField) ... ok
test_guess_content_type (test.test_fields.TestRequestField) ... ok
test_make_multipart (test.test_fields.TestRequestField) ... ok
test_render_part (test.test_fields.TestRequestField) ... ok
test_render_parts (test.test_fields.TestRequestField) ... ok
test_dict (test.test_filepost.TestIterfields) ... ok
test_tuple_list (test.test_filepost.TestIterfields) ... ok
test_explicit (test.test_filepost.TestMultipartEncoding) ... ok
test_field_encoding (test.test_filepost.TestMultipartEncoding) ... ok
test_filename (test.test_filepost.TestMultipartEncoding) ... ok
test_input_datastructures (test.test_filepost.TestMultipartEncoding) ... ok
test_request_fields (test.test_filepost.TestMultipartEncoding) ... ok
test_textplain (test.test_filepost.TestMultipartEncoding) ... ok
test_cannot_import_ssl (test.test_no_ssl.TestImportWithoutSSL) ... ok
test_import_urllib3 (test.test_no_ssl.TestImportWithoutSSL) ... ok
test_contextmanager (test.test_poolmanager.TestPoolManager) ... ok
test_manager_clear (test.test_poolmanager.TestPoolManager) ... ok
test_many_urls (test.test_poolmanager.TestPoolManager) ... ok
test_nohost (test.test_poolmanager.TestPoolManager) ... ok
test_same_url (test.test_poolmanager.TestPoolManager) ... ok
test_default_port (test.test_proxymanager.TestProxyManager) ... ok
test_invalid_scheme (test.test_proxymanager.TestProxyManager) ... ok
test_proxy_headers (test.test_proxymanager.TestProxyManager) ... ok
test_getheader (test.test_response.TestLegacyResponse) ... ok
test_getheaders (test.test_response.TestLegacyResponse) ... ok
test_body_blob (test.test_response.TestResponse) ... ok
test_cache_content (test.test_response.TestResponse) ... ok
test_chunked_decoding_deflate (test.test_response.TestResponse) ... ok
test_chunked_decoding_deflate2 (test.test_response.TestResponse) ... ok
test_chunked_decoding_gzip (test.test_response.TestResponse) ... ok
test_chunked_response_with_extensions (test.test_response.TestResponse) ... ok
test_chunked_response_without_crlf_on_end (test.test_response.TestResponse) ... ok
test_decode_bad_data (test.test_response.TestResponse) ... ok
test_decode_deflate (test.test_response.TestResponse) ... ok
test_decode_deflate_case_insensitve (test.test_response.TestResponse) ... ok
test_default (test.test_response.TestResponse) ... ok
test_deflate2_streaming (test.test_response.TestResponse) ... ok
test_deflate_streaming (test.test_response.TestResponse) ... ok
test_deflate_streaming_tell_intermediate_point (test.test_response.TestResponse) ... ok
test_empty_stream (test.test_response.TestResponse) ... ok
test_get_case_insensitive_headers (test.test_response.TestResponse) ... ok
test_gzipped_streaming (test.test_response.TestResponse) ... ok
test_gzipped_streaming_tell (test.test_response.TestResponse) ... ok
test_invalid_chunks (test.test_response.TestResponse) ... ok
test_io (test.test_response.TestResponse) ... ok
test_io_bufferedreader (test.test_response.TestResponse) ... ok
test_io_readinto (test.test_response.TestResponse) ... ok
Show that we can decode the gizpped and chunked body. ... ok
test_mock_httpresponse_stream (test.test_response.TestResponse) ... ok
test_mock_transfer_encoding_chunked (test.test_response.TestResponse) ... ok
test_mock_transfer_encoding_chunked_custom_read (test.test_response.TestResponse) ... ok
test_mock_transfer_encoding_chunked_unlmtd_read (test.test_response.TestResponse) ... ok
test_no_preload (test.test_response.TestResponse) ... ok
test_none (test.test_response.TestResponse) ... ok
test_preload (test.test_response.TestResponse) ... ok
test_read_not_chunked_response_as_chunks (test.test_response.TestResponse) ... ok
test_reference_read (test.test_response.TestResponse) ... ok
test_streaming (test.test_response.TestResponse) ... ok
test_streaming_tell (test.test_response.TestResponse) ... ok
Backoff is computed correctly ... ok
test_disabled (test.test_retry.RetryTest) ... ok
test_error_message (test.test_retry.RetryTest) ... ok
test_exhausted (test.test_retry.RetryTest) ... ok
Total can win if it's lower than the connect value ... ok
If no value is specified, should retry connects 3 times ... ok
A lower connect timeout than the total is honored ... ok
A lower read timeout than the total is honored ... ok
No second chances on read timeouts, by default ... ok
if Total is none, connect error should take precedence ... ok
test_sleep (test.test_retry.RetryTest) ... ok
test_status_forcelist (test.test_retry.RetryTest) ... ok
Retry string representation looks the way we expect ... ok
test_zero_backoff (test.test_retry.RetryTest) ... ok
test_Url_str (test.test_util.TestUtil) ... ok
test_add_stderr_logger (test.test_util.TestUtil) ... ok
test_disable_warnings (test.test_util.TestUtil) ... ok
test_get_host (test.test_util.TestUtil) ... ok
test_invalid_host (test.test_util.TestUtil) ... ok
test_invalid_timeouts (test.test_util.TestUtil) ... ok
test_is_fp_closed_object_has_fp (test.test_util.TestUtil) ... ok
test_is_fp_closed_object_has_neither_fp_nor_closed (test.test_util.TestUtil) ... ok
test_is_fp_closed_object_has_none_fp (test.test_util.TestUtil) ... ok
test_is_fp_closed_object_supports_closed (test.test_util.TestUtil) ... ok
test_make_headers (test.test_util.TestUtil) ... ok
test_netloc (test.test_util.TestUtil) ... ok
test_parse_url (test.test_util.TestUtil) ... ok
test_parse_url_invalid_IPv6 (test.test_util.TestUtil) ... ok
test_request_uri (test.test_util.TestUtil) ... ok
test_resolve_cert_reqs (test.test_util.TestUtil) ... ok
test_split_first (test.test_util.TestUtil) ... ok
test_ssl_wrap_socket_loads_certificate_directories (test.test_util.TestUtil) ... ok
test_ssl_wrap_socket_loads_the_cert_chain (test.test_util.TestUtil) ... ok
test_ssl_wrap_socket_loads_verify_locations (test.test_util.TestUtil) ... ok
test_ssl_wrap_socket_with_no_sni (test.test_util.TestUtil) ... ok
test_timeout (test.test_util.TestUtil) ... ok
test_timeout_elapsed (test.test_util.TestUtil) ... ok
test_timeout_str (test.test_util.TestUtil) ... ok
test_unparse_url (test.test_util.TestUtil) ... ok

======================================================================
ERROR: test_set_ssl_version_to_sslv3 (test.with_dummyserver.test_https.TestHTTPS_TLSv1)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/test/with_dummyserver/test_https.py", line 425, in test_set_ssl_version_to_sslv3
    self._pool.ssl_version = ssl.PROTOCOL_SSLv3
AttributeError: 'module' object has no attribute 'PROTOCOL_SSLv3'

======================================================================
ERROR: test_ssl_version_as_short_string (test.with_dummyserver.test_https.TestHTTPS_TLSv1)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/test/with_dummyserver/test_https.py", line 434, in test_ssl_version_as_short_string
    self.assertRaises(SSLError, self._pool.request, 'GET', '/')
  File "/nix/store/s8l7hkhchqwp2sljmz738f3fgi8yrl2k-python-2.7.13/lib/python2.7/unittest/case.py", line 473, in assertRaises
    callableObj(*args, **kwargs)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/request.py", line 68, in request
    **urlopen_kw)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/request.py", line 89, in request_encode_url
    return self.urlopen(method, url, **extra_kw)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connectionpool.py", line 559, in urlopen
    body=body, headers=headers)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connectionpool.py", line 345, in _make_request
    self._validate_conn(conn)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connectionpool.py", line 782, in _validate_conn
    conn.connect()
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connection.py", line 218, in connect
    resolved_ssl_version = resolve_ssl_version(self.ssl_version)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/util/ssl_.py", line 175, in resolve_ssl_version
    res = getattr(ssl, 'PROTOCOL_' + candidate)
AttributeError: 'module' object has no attribute 'PROTOCOL_SSLv3'
-------------------- >> begin captured logging << --------------------
urllib3.connectionpool: INFO: Starting new HTTPS connection (1): localhost
--------------------- >> end captured logging << ---------------------

======================================================================
ERROR: test_ssl_version_as_string (test.with_dummyserver.test_https.TestHTTPS_TLSv1)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/test/with_dummyserver/test_https.py", line 430, in test_ssl_version_as_string
    self.assertRaises(SSLError, self._pool.request, 'GET', '/')
  File "/nix/store/s8l7hkhchqwp2sljmz738f3fgi8yrl2k-python-2.7.13/lib/python2.7/unittest/case.py", line 473, in assertRaises
    callableObj(*args, **kwargs)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/request.py", line 68, in request
    **urlopen_kw)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/request.py", line 89, in request_encode_url
    return self.urlopen(method, url, **extra_kw)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connectionpool.py", line 559, in urlopen
    body=body, headers=headers)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connectionpool.py", line 345, in _make_request
    self._validate_conn(conn)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connectionpool.py", line 782, in _validate_conn
    conn.connect()
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/connection.py", line 218, in connect
    resolved_ssl_version = resolve_ssl_version(self.ssl_version)
  File "/tmp/nix-build-python2.7-urllib3-1.12.drv-0/urllib3-1.12/urllib3/util/ssl_.py", line 175, in resolve_ssl_version
    res = getattr(ssl, 'PROTOCOL_' + candidate)
AttributeError: 'module' object has no attribute 'PROTOCOL_PROTOCOL_SSLv3'
-------------------- >> begin captured logging << --------------------
urllib3.connectionpool: INFO: Starting new HTTPS connection (1): localhost
--------------------- >> end captured logging << ---------------------

Name                                     Stmts   Miss  Cover   Missing
----------------------------------------------------------------------
urllib3.py                                  35      4    89%   30-33
urllib3/_collections.py                    177      9    95%   4-10, 15-16, 236
urllib3/connection.py                      117      6    95%   102, 112, 128, 138, 155-157
urllib3/connectionpool.py                  288     46    84%   91, 199, 238, 248, 290, 302, 308, 313, 319, 366, 371, 377-381, 391-392, 520, 554, 604, 634-648, 656-659, 738-748, 765-766
urllib3/contrib.py                           0      0   100%   
urllib3/exceptions.py                       79      0   100%   
urllib3/fields.py                           68      0   100%   
urllib3/filepost.py                         38      4    89%   17, 71, 80, 83
urllib3/packages.py                          2      0   100%   
urllib3/packages/six.py                    217    108    50%   34-40, 50, 58-60, 96-98, 111-119, 191, 196-202, 206-214, 229-231, 236-242, 245, 250, 277-289, 303-314, 325-326, 337-378, 385
urllib3/packages/ssl_match_hostname.py       8      2    75%   8-10
urllib3/poolmanager.py                     117     38    68%   150-189, 223, 243-247, 267-276, 280
urllib3/request.py                          40     17    58%   49, 70, 87, 129-149
urllib3/response.py                        248     12    95%   146, 154-155, 219, 223-228, 237, 344, 462-463, 485
urllib3/util.py                              7      0   100%   
urllib3/util/connection.py                  57     23    60%   4-9, 24, 28-43, 64, 79, 92, 97
urllib3/util/request.py                     23      0   100%   
urllib3/util/response.py                    27      7    74%   47, 55, 58, 70-73
urllib3/util/retry.py                       98      6    94%   196, 237, 245, 252-254
urllib3/util/ssl_.py                       114     28    75%   64-72, 75-76, 79-82, 85-91, 94-112, 176, 273-280
urllib3/util/timeout.py                     57      1    98%   133
urllib3/util/url.py                         94      0   100%   
----------------------------------------------------------------------
TOTAL                                     1911    311    84%   
----------------------------------------------------------------------
Ran 188 tests in 0.655s

FAILED (SKIP=6, errors=3)
builder for ‘/nix/store/w1fxm91mry66hfb1cs7pynhjdadrijid-python2.7-urllib3-1.12.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22616

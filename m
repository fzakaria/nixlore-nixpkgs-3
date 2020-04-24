From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Fri, 24 Apr 2020 15:53:05 +0000
Message-ID: <84512.c619095195@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-619095195
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are interested in helping debug, on a recent git checkout, you can do:

```
nix-build -A apache-airflow
./result/bin/airflow initdb
./result/bin/airflow webserver
```

For others following, this is what the airflow command being run expands to:

```
#! /nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/syqcp8zb9c0vxj2sx6jbv5f9q7yki4jz-python3-3.7.7/bin:/nix/store/l8b7wpwwswfnx8fn86lk
3biliqak8yqq-python3.7-apache-airflow-1.10.5/bin:/nix/store/as7ys868sp1sraw25v8n9qyg69m91ay7-python3.7-ale
mbic-1.3.2/bin:/nix/store/fm5dpmrk6764m3izdl461hi9hsg2babw-python3.7-Mako-1.1.1/bin:/nix/store/qfi1h97flkd
ax6ag0n0aj7545xcivr5g-python3.7-setuptools-45.2.0/bin:/nix/store/0lh7lhyj4j81s8vj4d36xqww78naa17c-python3.
7-dill-0.3.1.1/bin:/nix/store/6wpjcjrv1w535by8zb7ryhzwzwq532dh-python3.7-Flask-1.1.1/bin:/nix/store/rlw9fv
i7wkx9vssb5gn9wyra189phb6s-python3.7-Babel-2.7.0/bin:/nix/store/rg7xn0k8j4m3anprpgd5cy3miniyjxsi-python3.7
-flask-appbuilder-2.3.0/bin:/nix/store/dp3xjjlnch72jx2kir24dh25fwl8c5y7-python3.7-nose-1.3.7/bin:/nix/stor
e/1vkwlq2808a47dl6j5pw5vz1yvd48dmx-python3.7-coverage-4.5.4/bin:/nix/store/yy5fw2a8jsh1c4kh1klhq7ng783nq6i
s-python3.7-PyJWT-1.7.1/bin:/nix/store/hscnbb4cfqs3mcf2sczh0glyzzmmzryx-python3.7-jsonschema-3.2.0/bin:/ni
x/store/gvk9kdxbc0x8l1g4pz73f4nfcch2vky4-python3.7-flask-swagger-0.2.14/bin:/nix/store/8bfwj384ppfbl55q8m0
xc3abn9l1v82x-python3.7-future-0.18.2/bin:/nix/store/xi2bbrnksf0gnzgrx1r7nx9hpbkrb9sj-python3.7-gunicorn-2
0.0.4/bin:/nix/store/h6gaivxalq87ad9j9qfaivwawwzn91a2-python3.7-json-merge-patch-0.2/bin:/nix/store/qfd6iq
4y6xfqf40w2z0513qy1v28maby-python3.7-Markdown-3.1.1/bin:/nix/store/5nrzmkl70n8xsms2xwb25yzn1mhwvyhk-python
3.7-numpy-1.18.1/bin:/nix/store/n98q8sa05crlxad8bhqsrn7ckzi3kcfl-python3.7-xlrd-1.2.0/bin:/nix/store/ra2nm
j9l26j4nn5cwizca99r88pi1dmx-python3.7-tables-3.6.1/bin:/nix/store/s9kfxlgqf98k6ycw2qvid1637jdcl21a-python3
.7-pbr-5.4.4/bin:/nix/store/j29xzrayzxmm4ifs3vw5qgd922s26v0d-python3.7-Pygments-2.5.2/bin:/nix/store/78mhx
6klcqxkipqaa2hd2nkvhwkh1xch-python3.7-docutils-0.16/bin:/nix/store/wyvzykym54601iry33v05hzp864cbqzi-python
3.7-chardet-3.0.4/bin:/nix/store/nqhiqcvayd6lvfhrflq3zaj81h2j5f30-python3.7-tabulate-0.8.6/bin'${PATH:+':'
}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/l8b7wpwwswfnx8fn86lk3biliqak8yqq-python3.7-apache-airflow-1.10.5/bin/.airflow-wra
pped"  "$@"
```

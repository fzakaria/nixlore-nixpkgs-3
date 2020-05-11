From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.apache-airflow: Webserver fails to start with "No module named 'airflow'"
Date: Mon, 11 May 2020 08:04:49 +0000
Message-ID: <84512.c626542052@nixpkgs.nixlore.dev>
In-Reply-To: <84512@nixpkgs.nixlore.dev>
References: <84512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84512#issuecomment-626542052
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed `Error: No module named 'airflow'` by https://github.com/hardenedlinux/NSM-data-analysis/blob/40603520116d385a91b8bd99194859012eb3790a/pkgs/python.nix#L35

But, there still have some problems such as can not change timezone via `airflow.cfg` or running error with celery worker. I'm not sure. if you have an idea about that.
- nix-build `nix-build python.nix `
```
./result/bin/airflow webserver                                                                                                         
[2020-05-11 01:04:36,898] {__init__.py:51} INFO - Using executor SequentialExecutor                                                      
  ____________       _____________                                                                                                       
 ____    |__( )_________  __/__  /________      __                                                                                       
____  /| |_  /__  ___/_  /_ __  /_  __ \_ | /| / /                                                                                       
___  ___ |  / _  /   _  __/ _  / / /_/ /_ |/ |/ /                                                                                        
 _/_/  |_/_/  /_/    /_/    /_/  \____/____/|__/
[2020-05-11 01:04:37,230] {dagbag.py:90} INFO - Filling up the DagBag from /home/gtrun/airflow/dags
Running the Gunicorn Server with:
Workers: 4 sync
Host: 0.0.0.0:8080
Timeout: 120
Logfiles: - -
=================================================================             
[2020-05-11 01:04:37 -0700] [31740] [INFO] Starting gunicorn 19.10.0 
[2020-05-11 01:04:37 -0700] [31740] [INFO] Listening at: http://0.0.0.0:8080 (31740)
[2020-05-11 01:04:37 -0700] [31740] [INFO] Using worker: sync
[2020-05-11 01:04:37 -0700] [31939] [INFO] Booting worker with pid: 31939
```
- nix-shell
```
with import <nixpkgs> { };
let
  own-airflow = pkgs.callPackage /home/gtrun/project/hardenedlinux-zeek-script/NSM-data-analysis/pkgs/python/apache-airflow {};
in
stdenv.mkDerivation {
  name = "env";
    buildInputs = [
      own-airflow
    ];
}
```
- output
```
eft]$ airflow webserver                                                                     
[2020-05-11 01:02:43,051] {__init__.py:51} INFO - Using executor SequentialExecutor                                                      
  ____________       _____________                                                                                                       
 ____    |__( )_________  __/__  /________      __                                                                                       
____  /| |_  /__  ___/_  /_ __  /_  __ \_ | /| / /                                                                                       
___  ___ |  / _  /   _  __/ _  / / /_/ /_ |/ |/ /                                                                                        
 _/_/  |_/_/  /_/    /_/    /_/  \____/____/|__/
[2020-05-11 01:02:43,367] {dagbag.py:90} INFO - Filling up the DagBag from /home/gtrun/airflow/dags
Running the Gunicorn Server with:
Workers: 4 sync
Host: 0.0.0.0:8080
Timeout: 120
Logfiles: - -
=================================================================             
[2020-05-11 01:02:44 -0700] [5942] [INFO] Starting gunicorn 19.10.0
[2020-05-11 01:02:44 -0700] [5942] [INFO] Listening at: http://0.0.0.0:8080 (5942)
[2020-05-11 01:02:44 -0700] [5942] [INFO] Using worker: sync
[2020-05-11 01:02:44 -0700] [6216] [INFO] Booting worker with pid: 6216
[2020-05-11 01:02:44,171] {__init__.py:51} INFO - Using executor SequentialExecutor
```

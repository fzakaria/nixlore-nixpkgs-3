From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airflow: fix gunicorn path #84512
Date: Mon, 11 May 2020 18:00:45 +0000
Message-ID: <87612.c626860738@nixpkgs.nixlore.dev>
In-Reply-To: <87612@nixpkgs.nixlore.dev>
References: <87612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87612#issuecomment-626860738
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@glittershark My club's member told me that timezone does not work with   `default_timezone = Europe/Amsterdam `. That still in a default timezone setting of UTC. So this PR just make sure you can running airflow without error.

- I was trying to change timezone via `airflow.cfg`.
```
airflow webserver                                                                                                                      
Traceback (most recent call last):                                                                                                       
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/bin/..airflow-wrapped-wrapped", line 22, in <module> 
    from airflow import configuration                                                                                                    
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/__init__.py", lin
e 39, in <module>                                                                                                                        
    from airflow.models import DAG                                                                                                       
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/models/__init__.p
y", line 21, in <module>                                                                                                                 
    from airflow.models.baseoperator import BaseOperator  # noqa: F401                                                                   
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/models/baseoperat
or.py", line 36, in <module>                                                                                                             
    from airflow.models.dag import DAG                                                                                                   
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/models/dag.py", l
ine 52, in <module>                                                                                                                      
    from airflow.utils.dates import cron_presets, date_range as utils_date_range                                                         
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/utils/dates.py", 
line 119, in <module>                                                                                                                    
    def round_time(dt, delta, start_date=timezone.make_aware(datetime.min)):                                                             
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3

    from airflow.models.dag import DAG                                                                                                   
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/models/dag.py", l
ine 52, in <module>                                                                                                                      
    from airflow.utils.dates import cron_presets, date_range as utils_date_range                                                         
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/utils/dates.py", 
line 119, in <module>                                                                                                                    
    def round_time(dt, delta, start_date=timezone.make_aware(datetime.min)):                                                             
  File "/nix/store/8n43ymks8hvgs9ld5hbpaqwm3av8r10d-python3.7-apache-airflow-1.10.5/lib/python3.7/site-packages/airflow/utils/timezone.py
", line 125, in make_aware
    return timezone.convert(value) 
  File "/nix/store/yc7gwccqrgca6lmn0bz3ixipabwn691a-python3.7-pendulum-2.0.5/lib/python3.7/site-packages/pendulum/tz/timezone.py", line 6
4, in convert
    return self._normalize(dt, dst_rule=dst_rule)
  File "/nix/store/yc7gwccqrgca6lmn0bz3ixipabwn691a-python3.7-pendulum-2.0.5/lib/python3.7/site-packages/pendulum/tz/timezone.py", line 1
11, in _normalize
    if transition.is_ambiguous(sec):
AttributeError: 'NoneType' object has no attribute 'is_ambiguous'
```

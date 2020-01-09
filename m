From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.7 pandas-0.25.3 failed to build/update
Date: Thu, 09 Jan 2020 04:43:21 +0000
Message-ID: <77357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77357
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Error during python3.7-pandas-0.25.3 upgrade
```
../../nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/window/test_timeseries_win
dow.py . [ 99%]                                                                                                                             
.............................                                            [ 99%]                                                             
../../nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/window/test_window.py . [ 
99%]                                                                                                                                        ...................                                                      [100%]                                                                                                                                                                                                         
=================================== FAILURES ===================================                                                            
_________________ test_numpy_ufuncs_other[DatetimeIndex-isinf] _________________                                                            
                                                                                                                                            
indices = DatetimeIndex(['2000-01-03', '2000-01-04', '2000-01-05', '2000-01-06',                                                                           '2000-01-07', '2000-01-10', '200...000-05-16', '2000-05-17', '2000-05-18', '2000-05-19'],                                                  dtype='datetime64[ns]', name=('A', 'B'), freq='B')                                                                            
func = <ufunc 'isinf'>                                                                                                                      
                                                                                                                                            
    @pytest.mark.parametrize(                                                                                                               
        "func", [np.isfinite, np.isinf, np.isnan, np.signbit], ids=lambda x: x.__name__                                                         )                                                                                                                                           def test_numpy_ufuncs_other(indices, func):                                                                                             
        # test ufuncs of numpy, see:                                                                                                        
        # http://docs.scipy.org/doc/numpy/reference/ufuncs.html                                                                             
                                                                                                                                            
        idx = indices                                                                                                                               if isinstance(idx, (DatetimeIndex, TimedeltaIndex)):                                                                                                                                                                                                                            
            # ok under numpy >= 1.17                                                                                                        
            if not _np_version_under1p17 and func in [np.isfinite]:                                                                         
                # Results in bool array                                                                                                     
                result = func(idx)                                                                                                                          assert isinstance(result, np.ndarray)                                                                                       
                assert not isinstance(result, Index)                                                                                        
            else:                                                                                                                           
                # raise TypeError or ValueError (PeriodIndex)                                                                               
                with pytest.raises(Exception):                                                                                              >                   func(idx)                                                                                                               
E                   Failed: DID NOT RAISE <class 'Exception'>                                                                               
                                                                                                                                            
/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/test_numpy_compat.py:92
: Failed                                                                                                                                    _________________ test_numpy_ufuncs_other[DatetimeIndex-isnan] _________________
                                                                                                                                            
indices = DatetimeIndex(['2000-01-03', '2000-01-04', '2000-01-05', '2000-01-06',                                                            
               '2000-01-07', '2000-01-10', '200...000-05-16', '2000-05-17', '2000-05-18', '2000-05-19'],                                    
              dtype='datetime64[ns]', name=('A', 'B'), freq='B')                                                                            func = <ufunc 'isnan'>                                                                                                                      
                                                                                                                                            
    @pytest.mark.parametrize(                                                                                                               
        "func", [np.isfinite, np.isinf, np.isnan, np.signbit], ids=lambda x: x.__name__                                                     
    )                                                                                                                                           def test_numpy_ufuncs_other(indices, func):                                                                                             
        # test ufuncs of numpy, see:                                                                                                        
        # http://docs.scipy.org/doc/numpy/reference/ufuncs.html                                                                             
                                                                                                                                            
        idx = indices                                                                                                                       
        if isinstance(idx, (DatetimeIndex, TimedeltaIndex)):                                                                                
                                                                                                                                            
            # ok under numpy >= 1.17                                                                                                        
            if not _np_version_under1p17 and func in [np.isfinite]:                                                                         
                # Results in bool array                                                                                                                     result = func(idx)                                                                                                          
                assert isinstance(result, np.ndarray)                                                                                       
                assert not isinstance(result, Index)                                                                                        
            else:                  
                # raise TypeError or ValueError (PeriodIndex)                                                                               
                with pytest.raises(Exception):                        
>                   func(idx)                                         
E                   Failed: DID NOT RAISE <class 'Exception'>                                                                               

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/test_numpy_compat.py:92
: Failed                           
________________ test_numpy_ufuncs_other[TimedeltaIndex-isinf] _________________                                                            

indices = TimedeltaIndex([  '1 days',   '2 days',   '3 days',   '4 days',   '5 days',                                                       
                  '6 days',   '7 days',   ...s',  '97 days',  '98 days',  '99 days', '100 days'],                                           
               dtype='timedelta64[ns]', name=('A', 'B'), freq='D')                                                                          
func = <ufunc 'isinf'>             

    @pytest.mark.parametrize(                                         
        "func", [np.isfinite, np.isinf, np.isnan, np.signbit], ids=lambda x: x.__name__                                                     
    )                              
    def test_numpy_ufuncs_other(indices, func):                       
        # test ufuncs of numpy, see:                                  
        # http://docs.scipy.org/doc/numpy/reference/ufuncs.html                                                                             
                                   
        idx = indices              
        if isinstance(idx, (DatetimeIndex, TimedeltaIndex)):                                                                                
                                   
            # ok under numpy >= 1.17                                  
            if not _np_version_under1p17 and func in [np.isfinite]:                                                                         
                # Results in bool array                               
                result = func(idx)                                    
                assert isinstance(result, np.ndarray)                                                                                       
                assert not isinstance(result, Index)                                                                                        
            else:                  
                # raise TypeError or ValueError (PeriodIndex)                                                                               
                with pytest.raises(Exception):                        
>                   func(idx)                                         
E                   Failed: DID NOT RAISE <class 'Exception'>                                                                               

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/test_numpy_compat.py:92
: Failed                           
________________ test_numpy_ufuncs_other[TimedeltaIndex-isnan] _________________                                                 [707/10452]

indices = TimedeltaIndex([  '1 days',   '2 days',   '3 days',   '4 days',   '5 days',                                                       
                  '6 days',   '7 days',   ...s',  '97 days',  '98 days',  '99 days', '100 days'],                                           
               dtype='timedelta64[ns]', name=('A', 'B'), freq='D')                                                                          
func = <ufunc 'isnan'>             

    @pytest.mark.parametrize(                                         
        "func", [np.isfinite, np.isinf, np.isnan, np.signbit], ids=lambda x: x.__name__                                                     
    )                              
    def test_numpy_ufuncs_other(indices, func):                       
        # test ufuncs of numpy, see:                                  
        # http://docs.scipy.org/doc/numpy/reference/ufuncs.html                                                                             
                                   
        idx = indices              
        if isinstance(idx, (DatetimeIndex, TimedeltaIndex)):                                                                                
                                   
            # ok under numpy >= 1.17                                  
            if not _np_version_under1p17 and func in [np.isfinite]:                                                                         
                # Results in bool array                               
                result = func(idx)                                    
                assert isinstance(result, np.ndarray)                                                                                       
                assert not isinstance(result, Index)                                                                                        
            else:                  
                # raise TypeError or ValueError (PeriodIndex)                                                                               
                with pytest.raises(Exception):                        
>                   func(idx)                                         
E                   Failed: DID NOT RAISE <class 'Exception'>                                                                               

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/test_numpy_compat.py:92
: Failed                           
_ TestDatetimeIndexOps.test_order_without_freq[None-index_dates2-expected_dates2] _                                                         

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff8934f3d0>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = None            

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02', '2011-01-03', '2011-01-05', 'NaT', 'NaT'], dtype='datetime64[ns]', name='idx', freq=None)
E       [right]: DatetimeIndex(['NaT', 'NaT', '2011-01-02', '2011-01-03', '2011-01-05'], dtype='datetime64[ns]', name='idx', freq=None)

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq['UTC'-index_dates2-expected_dates2] _                                                        

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff8935c450>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = 'UTC'           

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                   
E                      '2011-01-05 00:00:00+00:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, UTC]', name='idx', freq=None)                                                                   
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                            
E                      '2011-01-05 00:00:00+00:00'],                                                                                        
E                     dtype='datetime64[ns, UTC]', name='idx', freq=None)                                                                   

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq['US/Eastern'-index_dates2-expected_dates2] _                                                 

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff89377350>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = 'US/Eastern'                                       

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00-05:00', '2011-01-03 00:00:00-05:00',                                                   
E                      '2011-01-05 00:00:00-05:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, US/Eastern]', name='idx', freq=None)                                                            
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00-05:00', '2011-01-03 00:00:00-05:00',                                                            
E                      '2011-01-05 00:00:00-05:00'],                                                                                        
E                     dtype='datetime64[ns, US/Eastern]', name='idx', freq=None)                                                            

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq['Asia/Tokyo'-index_dates2-expected_dates2] _                                                 

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff892eb490>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = 'Asia/Tokyo'                                       

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff892eb490>                                   [539/10452]
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = 'Asia/Tokyo'                                       

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+09:00', '2011-01-03 00:00:00+09:00',                                                   
E                      '2011-01-05 00:00:00+09:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, Asia/Tokyo]', name='idx', freq=None)                                                            
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+09:00', '2011-01-03 00:00:00+09:00',                                                            
E                      '2011-01-05 00:00:00+09:00'],                                                                                        
E                     dtype='datetime64[ns, Asia/Tokyo]', name='idx', freq=None)                                                            

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq['dateutil/US/Pacific'-index_dates2-expected_dates2] _                                        

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff891c3f10>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = 'dateutil/US/Pacific'                              

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00-08:00', '2011-01-03 00:00:00-08:00',                                                   
E                      '2011-01-05 00:00:00-08:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, tzfile('US/Pacific')]', name='idx', freq=None)                                                  
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00-08:00', '2011-01-03 00:00:00-08:00',                                                            
E                      '2011-01-05 00:00:00-08:00'],                                                                                        
E                     dtype='datetime64[ns, tzfile('US/Pacific')]', name='idx', freq=None)                                                  

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq['dateutil/Asia/Singapore'-index_dates2-expected_dates2] _                                    

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff89254a90>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = 'dateutil/Asia/Singapore'                          

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    ) 
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+08:00', '2011-01-03 00:00:00+08:00',                                                   
E                      '2011-01-05 00:00:00+08:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, tzfile('Singapore')]', name='idx', freq=None)                                                   
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+08:00', '2011-01-03 00:00:00+08:00',                                                            
E                      '2011-01-05 00:00:00+08:00'],                                                                                        
E                     dtype='datetime64[ns, tzfile('Singapore')]', name='idx', freq=None)                                                   

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[tzutc()-index_dates2-expected_dates2] _                                                      

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff891d9750>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = tzutc()                                            

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)
E       AssertionError: Index are different                                                                                      [367/10452]
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                   
E                      '2011-01-05 00:00:00+00:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, tzutc()]', name='idx', freq=None)                                                               
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                            
E                      '2011-01-05 00:00:00+00:00'],                                                                                        
E                     dtype='datetime64[ns, tzutc()]', name='idx', freq=None)                                                               

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[tzlocal()-index_dates2-expected_dates2] _                                                    

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff892cce10>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = tzlocal()                                          

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                   
E                      '2011-01-05 00:00:00+00:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, tzlocal()]', name='idx', freq=None)                                                             
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                            
E                      '2011-01-05 00:00:00+00:00'],                                                                                        
E                     dtype='datetime64[ns, tzlocal()]', name='idx', freq=None)                                                             

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[pytz.FixedOffset(300)-index_dates2-expected_dates2] _                                        
E       AssertionError: Index are different                                                                                      [320/10452]
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                   
E                      '2011-01-05 00:00:00+00:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, tzlocal()]', name='idx', freq=None)                                                             
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                            
E                      '2011-01-05 00:00:00+00:00'],                                                                                        
E                     dtype='datetime64[ns, tzlocal()]', name='idx', freq=None)                                                             

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[pytz.FixedOffset(300)-index_dates2-expected_dates2] _                                        

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff892ea550>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = pytz.FixedOffset(300)                              

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+05:00', '2011-01-03 00:00:00+05:00',                                                   
E                      '2011-01-05 00:00:00+05:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, pytz.FixedOffset(300)]', name='idx', freq=None)                                                 
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+05:00', '2011-01-03 00:00:00+05:00',                                                            
E                      '2011-01-05 00:00:00+05:00'],                                                                                        
E                     dtype='datetime64[ns, pytz.FixedOffset(300)]', name='idx', freq=None)                                                 

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[<UTC>-index_dates2-expected_dates2] _                                                        

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff892c5b90>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = <UTC>           

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                   
E                      '2011-01-05 00:00:00+00:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, UTC]', name='idx', freq=None)                                                                   
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                            
E                      '2011-01-05 00:00:00+00:00'],                                                                                        
E                     dtype='datetime64[ns, UTC]', name='idx', freq=None)                                                                   

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[pytz.FixedOffset(-300)-index_dates2-expected_dates2] _                                       

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff89114f90>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = pytz.FixedOffset(-300)                             

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff89114f90>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = pytz.FixedOffset(-300)                             

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00-05:00', '2011-01-03 00:00:00-05:00',                                                   
E                      '2011-01-05 00:00:00-05:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, pytz.FixedOffset(-300)]', name='idx', freq=None)                                                
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00-05:00', '2011-01-03 00:00:00-05:00',                                                            
E                      '2011-01-05 00:00:00-05:00'],                                                                                        
E                     dtype='datetime64[ns, pytz.FixedOffset(-300)]', name='idx', freq=None)                                                

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[datetime.timezone.utc-index_dates2-expected_dates2] _                                        

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff89150710>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = datetime.timezone.utc                              

    @pytest.mark.parametrize(                                                                                                    [158/10452]
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                   
E                      '2011-01-05 00:00:00+00:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, UTC]', name='idx', freq=None)                                                                   
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+00:00', '2011-01-03 00:00:00+00:00',                                                            
E                      '2011-01-05 00:00:00+00:00'],                                                                                        
E                     dtype='datetime64[ns, UTC]', name='idx', freq=None)                                                                   

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[datetime.timezone(datetime.timedelta(seconds=3600))-index_dates2-expected_dates2] _

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff8916f690>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = datetime.timezone(datetime.timedelta(seconds=3600))                                                                      

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                     [90/10452]
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00+01:00', '2011-01-03 00:00:00+01:00',                                                   
E                      '2011-01-05 00:00:00+01:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, UTC+01:00]', name='idx', freq=None)                                                             
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00+01:00', '2011-01-03 00:00:00+01:00',                                                            
E                      '2011-01-05 00:00:00+01:00'],                                                                                        
E                     dtype='datetime64[ns, UTC+01:00]', name='idx', freq=None)                                                             

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
_ TestDatetimeIndexOps.test_order_without_freq[datetime.timezone(datetime.timedelta(days=-1, seconds=82800), 'foo')-index_dates2-expected_da
tes2] _                            

self = <pandas.tests.indexes.datetimes.test_ops.TestDatetimeIndexOps object at 0x7fff89322790>                                              
index_dates = [NaT, '2011-01-03', '2011-01-05', '2011-01-02', NaT]                                                                          
expected_dates = [NaT, NaT, '2011-01-02', '2011-01-03', '2011-01-05']                                                                       
tz_naive_fixture = datetime.timezone(datetime.timedelta(days=-1, seconds=82800), 'foo')                                                     

    @pytest.mark.parametrize(                                         
        "index_dates,expected_dates",                                 
        [                          
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                ["2011-01-01", "2011-01-03", "2011-01-05", "2011-01-02", "2011-01-01"],                                                     
                ["2011-01-01", "2011-01-01", "2011-01-02", "2011-01-03", "2011-01-05"],                                                     
            ),                     
            (                      
                [pd.NaT, "2011-01-03", "2011-01-05", "2011-01-02", pd.NaT],                                                                 
                [pd.NaT, pd.NaT, "2011-01-02", "2011-01-03", "2011-01-05"],                                                                 
            ),                     
        ],                         
    )                              
    def test_order_without_freq(self, index_dates, expected_dates, tz_naive_fixture):                                                       
        tz = tz_naive_fixture                                         
                                   
        # without freq             
        index = DatetimeIndex(index_dates, tz=tz, name="idx")                                                                               
        expected = DatetimeIndex(expected_dates, tz=tz, name="idx")                                                                         
                                   
        ordered = index.sort_values()                                 
>       tm.assert_index_equal(ordered, expected)                      
E       AssertionError: Index are different                           
E                                  
E       Index values are different (100.0 %)                          
E       [left]:  DatetimeIndex(['2011-01-02 00:00:00-01:00', '2011-01-03 00:00:00-01:00',                                                   
E                      '2011-01-05 00:00:00-01:00',                       'NaT',                                                            
E                                            'NaT'],                                                                                        
E                     dtype='datetime64[ns, foo]', name='idx', freq=None)                                                                   
E       [right]: DatetimeIndex([                      'NaT',                       'NaT',                                                   
E                      '2011-01-02 00:00:00-01:00', '2011-01-03 00:00:00-01:00',                                                            
E                      '2011-01-05 00:00:00-01:00'],                                                                                        
E                     dtype='datetime64[ns, foo]', name='idx', freq=None)                                                                   

/nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/indexes/datetimes/test_ops.py:2
62: AssertionError                 
=============================== warnings summary =============================== 
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
  /nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327: PytestUnkno
wnMarkWarning: Unknown pytest.mark.single - is this a typo?  You can register custom marks to avoid this warning - for details, see https://
docs.pytest.org/en/latest/mark.html
    PytestUnknownMarkWarning,                                         

/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
  /nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327: PytestUnkno
wnMarkWarning: Unknown pytest.mark.high_memory - is this a typo?  You can register custom marks to avoid this warning - for details, see htt
ps://docs.pytest.org/en/latest/mark.html
    PytestUnknownMarkWarning,                                         

/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
  /nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327: PytestUnkno
wnMarkWarning: Unknown pytest.mark.slow - is this a typo?  You can register custom marks to avoid this warning - for details, see https://do
cs.pytest.org/en/latest/mark.html
    PytestUnknownMarkWarning,                                         

/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
  /nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327: PytestUnkno
wnMarkWarning: Unknown pytest.mark.clipboard - is this a typo?  You can register custom marks to avoid this warning - for details, see https
://docs.pytest.org/en/latest/mark.html
    PytestUnknownMarkWarning,                                         

/nix/store/s01cni4nxsxgvwivyg6093p9a9dfi0v9-python3.7-html5lib-1.0.1/lib/python3.7/site-packages/html5lib/_trie/_base.py:3
  /nix/store/s01cni4nxsxgvwivyg6093p9a9dfi0v9-python3.7-html5lib-1.0.1/lib/python3.7/site-packages/html5lib/_trie/_base.py:3: DeprecationWar
ning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated since Python 3.3,and in 3.9 it will sto
p working                          
    from collections import Mapping                                   

/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
  /nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327: PytestUnkno
wnMarkWarning: Unknown pytest.mark.db - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs
.pytest.org/en/latest/mark.html    
    PytestUnknownMarkWarning,                                         

/nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327
  /nix/store/j67w2w5wkynixggh9qsqc479jci206hm-python3.7-pytest-5.3.2/lib/python3.7/site-packages/_pytest/mark/structures.py:327: PytestUnkno
wnMarkWarning: Unknown pytest.mark.network - is this a typo?  You can register custom marks to avoid this warning - for details, see https:/
/docs.pytest.org/en/latest/mark.html
    PytestUnknownMarkWarning,                                         

tests/arrays/test_integer.py::test_ufuncs_single_int[sign]                                                                                  
  /nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/arrays/test_integer.py:753: R
untimeWarning: invalid value encountered in sign                      
    expected = integer_array(ufunc(a.astype(float)))                                                                                        

tests/arrays/test_integer.py::test_ufuncs_single_int[sign]                                                                                  
  /nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/tests/arrays/test_integer.py:758: R
untimeWarning: invalid value encountered in sign                      
    expected = pd.Series(integer_array(ufunc(a.astype(float))))                                                                             

tests/frame/test_missing.py::TestDataFrameMissingData::test_fillna_categorical_nan                                                          
  /nix/store/9jl7rqxx2x5y8x2nv5h6zi93x6aw97v7-python3.7-numpy-1.18.0/lib/python3.7/site-packages/numpy/lib/nanfunctions.py:1116: RuntimeWarn
ing: All-NaN slice encountered     
    overwrite_input=overwrite_input)                                  

tests/groupby/test_filters.py::test_filter_and_transform_with_non_unique_float_index                                                        
  /nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/core/indexes/base.py:2897: FutureWa
rning: elementwise comparison failed; returning scalar instead, but in the future will perform elementwise comparison
    return self._engine.get_loc(key)                                  

tests/sparse/test_pivot.py::TestPivotTable::test_pivot_table                                                                                
  /nix/store/jhpk8yj2vc2w0rjcaa8as30skgl56zrb-python3.7-pandas-0.25.3/lib/python3.7/site-packages/pandas/core/arrays/sparse.py:1658: Runtime
Warning: invalid value encountered in double_scalars                  
    return sp_sum / ct             

-- Docs: https://docs.pytest.org/en/latest/warnings.html                                                                                    
= 18 failed, 37639 passed, 741 skipped, 23776 deselected, 434 xfailed, 3 xpassed, 27 warnings in 609.13s (0:10:09) =
builder for '/nix/store/ikyiy8j3nn182m9dpcqwwjh4iscv6avy-python3.7-pandas-0.25.3.drv' failed with exit code 1
cannot build derivation '/nix/store/ipzpcb34b8m23x1pd117x8c859dyd30s-python3-3.7.6-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/md2s2gcnpz93vnz41bpc8hf6d4jlgzlg-user-environment.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nvbngli1rq6d845v3p0yq2lq36ir315r-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/432s3w8yqn7kni7jrsl858iqn411g272-nixos-system-lenovo-nixos-19.09.1791.ac218438bdb.drv': 1 dependencies c
ouldn't be built                   
error: build of '/nix/store/432s3w8yqn7kni7jrsl858iqn411g272-nixos-system-lenovo-nixos-19.09.1791.ac218438bdb.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Error during nixos system update having panda as unstable
2. unstable.python37Packages.pandas

**Expected behavior**
pandas to be updated

**Additional context**
Usual system update

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.8, NixOS, 19.09.1778.db3e8325a9b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"home-manager-19.09, nixos-19.09.1791.ac218438bdb, unstable-20.03pre208413.e1eedf29e5d"`
 - channels(mudrii): `"home-manager, unstable-20.03pre196836.1c40ee6fc44"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77357
